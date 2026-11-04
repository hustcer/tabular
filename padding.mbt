// Padding expansion follows tabled; see THIRD_PARTY_NOTICES.md.

///|
pub using @papergrid {type Indent, type Sides}

///|
/// Choose the fill character independently for each side of a cell.
///
/// ```mbt check
/// test {
///   let table = @tabular.Table::from_rows([["x"]]).with_(
///     @tabular.Padding::new(1, 1, 1, 1).fill(
///       left='>',
///       right='<',
///       top='^',
///       bottom='v',
///     ),
///   )
///   assert_eq(table.to_string(), "+---+\n|^^^|\n|>x<|\n|vvv|\n+---+")
/// }
/// ```
pub fn Padding::fill(
  self : Padding,
  left~ : Char,
  right~ : Char,
  top~ : Char,
  bottom~ : Char,
) -> Padding {
  { ..self, fills: Sides::new(left~, right~, top~, bottom~), }
}

///|
pub fn Padding::to_sides(self : Padding) -> Sides[Indent] {
  Sides::new(
    left=Indent::new(self.left, self.fills.left),
    right=Indent::new(self.right, self.fills.right),
    top=Indent::new(self.top, self.fills.top),
    bottom=Indent::new(self.bottom, self.fills.bottom),
  )
}

///|
pub fn Padding::from_sides(sides : Sides[Indent]) -> Padding {
  Padding::new(
    sides.left.size,
    sides.right.size,
    sides.top.size,
    sides.bottom.size,
  ).fill(
    left=sides.left.fill,
    right=sides.right.fill,
    top=sides.top.fill,
    bottom=sides.bottom.fill,
  )
}

///|
pub fn Margin::to_sides(self : Margin) -> Sides[Indent] {
  Sides::new(
    left=Indent::new(self.left, self.fill_left),
    right=Indent::new(self.right, self.fill_right),
    top=Indent::new(self.top, self.fill_top),
    bottom=Indent::new(self.bottom, self.fill_bottom),
  )
}

///|
pub fn Margin::from_sides(sides : Sides[Indent]) -> Margin {
  Margin::new(
    left=sides.left.size,
    right=sides.right.size,
    top=sides.top.size,
    bottom=sides.bottom.size,
  ).fill(
    left=sides.left.fill,
    right=sides.right.fill,
    top=sides.top.fill,
    bottom=sides.bottom.fill,
  )
}

///|
#derive(Eq, Compare, Debug)
pub(all) enum PaddingExpand {
  Horizontal
  Vertical
}

///|
pub impl CellOption for PaddingExpand with fn change(self, table, entity) {
  let records = @papergrid.IterRecords::new(table.rows)
  let dimensions = match self {
    Horizontal =>
      @papergrid.IterGridDimension::measure_widths(records, table.config)
    Vertical =>
      @papergrid.IterGridDimension::measure_heights(records, table.config)
  }
  for position in entity.iter(table.count_rows(), table.count_cols()) {
    let (row, col) = position
    let text = records.get_cell(row, col)
    let (size, total) = match self {
      Horizontal => (@papergrid.get_text_dimension(text).1, dimensions[col])
      Vertical => (@papergrid.count_lines(text), dimensions[row])
    }
    if size >= total {
      continue
    }
    let space = total - size
    let pad = table.config.get_padding(row, col)
    let pad = match self {
      Horizontal => {
        let (left, right) = match table.config.align_at(row, col) {
          Left => (0, space)
          Right => (space, 0)
          Center => (space / 2, space - space / 2)
        }
        {
          ..pad,
          left: { ..pad.left, size: left, },
          right: { ..pad.right, size: right, },
        }
      }
      Vertical => {
        let (top, bottom) = match table.config.valign_at(row, col) {
          Top => (0, space)
          Bottom => (space, 0)
          Center => (space / 2, space - space / 2)
        }
        {
          ..pad,
          top: { ..pad.top, size: top, },
          bottom: { ..pad.bottom, size: bottom, },
        }
      }
    }
    table.config.set_padding_sides(Entity::Cell(row, col), pad)
  }
}

///|
pub impl TableOption for PaddingExpand with fn change(self, table) {
  CellOption::change(self, table, Entity::Global)
}

///|
pub extend PaddingExpand with Eq::{not_equal, equal}

///|
pub extend PaddingExpand with Compare::{op_lt, op_le, op_ge, compare, op_gt}

///|
pub extend PaddingExpand with @debug.Debug::{to_repr}

///|
pub extend PaddingExpand with CellOption::{
  change as change_cell,
  hint_change as hint_change_cell,
}

///|
pub extend PaddingExpand with TableOption::{change, hint_change}
