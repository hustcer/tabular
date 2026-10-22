///|
fn table_width(table : Table, widths : Array[Int32]) -> Int32 {
  widths
  .iter()
  .take(table.count_cols())
  .fold(init=0, (sum, value) => sum + value) +
  table.config.count_vertical(table.count_cols()) +
  table.config.margin_left +
  table.config.margin_right
}

///|
// Width lists retain surplus entries, but priorities must only see real columns.
fn Table::column_widths(self : Table) -> Array[Int32] {
  self.dimension.estimate(self)
  self.dimension.get_widths().unwrap()[:self.count_cols()].to_owned()
}

///|
fn Table::set_column_widths(self : Table, widths : Array[Int32]) -> Unit {
  let cached = self.dimension.get_widths().unwrap()
  for col, width in widths {
    cached[col] = width
  }
  self.dimension.set_widths(cached)
}

///|
fn minimum_widths(table : Table) -> Array[Int32] {
  let rows = Array::makei(table.count_rows(), _ => {
    Array::make(table.count_cols(), "")
  })
  @papergrid.IterGridDimension::measure_widths(
    @papergrid.IterRecords::new(rows),
    table.config,
  )
}

///|
fn[P : ResizeSelector] decrease_widths(
  widths : Array[Int32],
  mins : Array[Int32],
  amount : Int32,
  priority : P,
) -> Unit {
  let priority = ResizeSelector::fresh(priority)
  let mut remaining = amount
  let mut available = 0
  for col in 0..<widths.length() {
    available += Int32::max(0, widths[col] - mins[col])
  }
  while remaining > 0 && available > 0 {
    guard ResizeSelector::select(priority, mins, widths) is Some(col) else {
      break
    }
    if widths[col] <= mins[col] {
      continue
    }
    widths[col] -= 1
    remaining -= 1
    available -= 1
  }
}

///|
fn decrease_cells(
  table : Table,
  widths : Array[Int32],
  mins : Array[Int32],
) -> Array[(Int32, Int32, Int32)] {
  let points = []
  let cols = table.count_cols()
  for col in 0..<cols {
    for row in 0..<table.count_rows() {
      if col >= table.rows[row].length() ||
        !table.config.is_cell_visible(row, col) {
        continue
      }
      let end_ = Int32::min(cols, col + table.config.col_span_at(row, col))
      let mut width = 0
      let mut minimum = 0
      for index in col..<end_ {
        width += widths[index]
        minimum += mins[index]
        if index > col && table.config.has_vertical(index, cols) {
          width += 1
          minimum += 1
        }
      }
      if width >= minimum {
        let (left, right, _, _) = table.config.padding_at(row, col)
        points.push((row, col, Int32::max(0, width - left - right)))
      }
    }
  }
  points
}
