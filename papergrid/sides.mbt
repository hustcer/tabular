///|
/// A character repeated to occupy an inner or outer indent.
#derive(Eq, Compare, Debug, Hash)
pub(all) struct Indent {
  fill : Char
  size : Int32
}

///|
pub fn Indent::new(size : Int32, fill : Char) -> Indent {
  { size: Int32::max(0, size), fill, }
}

///|
pub fn Indent::spaced(size : Int32) -> Indent {
  Indent::new(size, ' ')
}

///|
pub fn Indent::zero() -> Indent {
  Indent::spaced(0)
}

///|
pub fn Indent::default() -> Indent {
  Indent::zero()
}

///|
pub impl Default for Indent with fn default() {
  Indent::zero()
}

///|
pub fn Indent::is_empty(self : Indent) -> Bool {
  self.size == 0
}

///|
/// Values associated with the left, right, top, and bottom of a box.
#derive(Eq, Compare, Debug, Hash)
pub(all) struct Sides[T] {
  left : T
  right : T
  top : T
  bottom : T
}

///|
pub fn[T] Sides::new(left~ : T, right~ : T, top~ : T, bottom~ : T) -> Sides[T] {
  { left, right, top, bottom, }
}

///|
pub fn[T] Sides::filled(value : T) -> Sides[T] {
  Sides::new(left=value, right=value, top=value, bottom=value)
}

///|
pub fn[T : Default] Sides::default() -> Sides[T] {
  Sides::new(
    left=T::default(),
    right=T::default(),
    top=T::default(),
    bottom=T::default(),
  )
}

///|
pub impl[T : Default] Default for Sides[T] with fn default() {
  Sides::default()
}

///|
pub fn[T, U] Sides::map(self : Sides[T], f : (T) -> U) -> Sides[U] {
  Sides::new(
    left=f(self.left),
    right=f(self.right),
    top=f(self.top),
    bottom=f(self.bottom),
  )
}

///|
pub fn[T, U] Sides::fold(self : Sides[T], init : U, f : (U, T) -> U) -> U {
  f(f(f(f(init, self.left), self.right), self.top), self.bottom)
}

///|
pub fn[T] Sides::is_empty(self : Sides[T?]) -> Bool {
  self.left is None &&
  self.right is None &&
  self.top is None &&
  self.bottom is None
}

///|
/// An offset from the start or end of an axis.
#derive(Eq, Compare, Debug, Hash)
pub(all) enum Offset {
  Start(Int32)
  End(Int32)
}

///|
pub fn Offset::from_int(value : Int32) -> Offset {
  if value > 0 {
    Start(value)
  } else {
    End(if value == -2147483648 { 2147483647 } else { -value })
  }
}

///|
fn Offset::signed(self : Offset) -> Int32 {
  match self {
    Start(value) => Int32::max(0, value)
    End(value) => -Int32::max(0, value)
  }
}

///|
pub extend Indent with Eq::{not_equal, equal}

///|
pub extend Indent with Compare::{op_lt, op_le, op_ge, compare, op_gt}

///|
pub extend Indent with @debug.Debug::{to_repr}

///|
pub extend Indent with Hash::{hash, hash_combine}

///|
pub extend Sides with Eq::{not_equal, equal}

///|
pub extend Sides with Compare::{op_lt, op_le, op_ge, compare, op_gt}

///|
pub extend Sides with @debug.Debug::{to_repr}

///|
pub extend Sides with Hash::{hash, hash_combine}

///|
pub extend Offset with Eq::{not_equal, equal}

///|
pub extend Offset with Compare::{op_lt, op_le, op_ge, compare, op_gt}

///|
pub extend Offset with @debug.Debug::{to_repr}

///|
pub extend Offset with Hash::{hash, hash_combine}
