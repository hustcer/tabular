///|
pub struct Style {
  borders : @papergrid.Borders
  horizontal_lines : @papergrid.HorizontalLines
  custom_horizontal_lines : Array[(Int32, @papergrid.HorizontalLine)]
}

///|
pub enum Align {
  Left
  Right
  Center
}

///|
pub enum VAlign {
  Top
  Bottom
  Center
}

///|
pub enum Width {}

///|
pub enum Height {}

///|
pub enum Format {
  Surround(String, String, Bool)
  Value(String, Bool)
  Content((String) -> String, Bool)
  Positioned((String, Int32, Int32) -> String, Bool)
}

///|
pub struct Rows {
  start : Int32
  end_ : Int32
  skip_n : Int32
  step_n : Int32
  exclude : Rows?
  predicate : ((Entity) -> Bool)?
}

///|
pub struct Cols {
  start : Int32
  end_ : Int32
  skip_n : Int32
  step_n : Int32
  exclude : Cols?
  predicate : ((Entity) -> Bool)?
}

///|
pub struct Cell {
  row : Int32
  col : Int32
}

///|
pub struct ByColName {
  name : String
}

///|
pub using @papergrid {type Entity}

///|
pub enum SegmentKind {
  All
  Range(Int32, Int32, Int32, Int32)
  RowsOnly(Rows)
  ColsOnly(Cols)
  CellOnly(Cell)
  Cross(Rows, Cols)
  InverseRows(Rows)
  InverseCols(Cols)
  InverseCell(Cell)
  Union2(Segment, Segment)
  Diff2(Segment, Segment)
}

///|
pub struct Segment {
  kind : SegmentKind
  skip_n : Int32
  step_n : Int32
}

///|
pub enum Setting {
  Align(Align)
  VAlign(VAlign)
  Pad(Padding)
  W(@papergrid.WidthMode)
  H(@papergrid.HeightMode)
  Fmt(Format)
  SpanCol(Int32)
  SpanRow(Int32)
}

///|
#derive(Eq, Compare, Debug)
pub struct Padding {
  left : Int32
  right : Int32
  top : Int32
  bottom : Int32
  fills : @papergrid.Sides[Char]
}

///|
pub struct HorizontalLine {
  line : @papergrid.HorizontalLine
}

///|
pub enum Span {}

///|
pub enum Panel {}

///|
pub extend Padding with Eq::{not_equal, equal}

///|
pub extend Padding with Compare::{op_lt, op_le, op_ge, compare, op_gt}

///|
pub extend Padding with @debug.Debug::{to_repr}
