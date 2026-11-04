///|
/// Outer table spacing. Fill characters are configurable for each side.
#derive(Debug)
pub struct Margin {
  left : Int32
  right : Int32
  top : Int32
  bottom : Int32
  fill_left : Char
  fill_right : Char
  fill_top : Char
  fill_bottom : Char
}

///|
pub fn Margin::new(
  left~ : Int32,
  right~ : Int32,
  top~ : Int32,
  bottom~ : Int32,
) -> Margin {
  {
    left: Int32::max(0, left),
    right: Int32::max(0, right),
    top: Int32::max(0, top),
    bottom: Int32::max(0, bottom),
    fill_left: ' ',
    fill_right: ' ',
    fill_top: ' ',
    fill_bottom: ' ',
  }
}

///|
pub fn Margin::fill(
  self : Margin,
  left~ : Char,
  right~ : Char,
  top~ : Char,
  bottom~ : Char,
) -> Margin {
  {
    ..self,
    fill_left: left,
    fill_right: right,
    fill_top: top,
    fill_bottom: bottom,
  }
}

///|
pub impl TableOption for Margin with fn change(self, table) {
  table.config.set_margin(
    self.top,
    self.bottom,
    self.left,
    self.right,
    self.fill_top,
    self.fill_bottom,
    self.fill_left,
    self.fill_right,
  )
}

///|
pub extend Margin with @debug.Debug::{to_repr}

///|
pub extend Margin with TableOption::{change, hint_change}
