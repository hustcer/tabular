///|
/// Dimensions computed using cached cell text widths and line counts.
#derive(Eq, Debug)
pub struct PeekableGridDimension {
  mut widths : Array[Int32]
  mut heights : Array[Int32]
}

///|
pub fn PeekableGridDimension::default() -> PeekableGridDimension {
  { widths: [], heights: [], }
}

///|
pub fn PeekableGridDimension::measure_widths(
  records : IterRecords,
  config : SpannedConfig,
) -> Array[Int32] {
  measure_axis(records, config, true, cached=true)
}

///|
pub fn PeekableGridDimension::measure_heights(
  records : IterRecords,
  config : SpannedConfig,
) -> Array[Int32] {
  measure_axis(records, config, false, cached=true)
}

///|
pub fn PeekableGridDimension::measure(
  records : IterRecords,
  config : SpannedConfig,
) -> (Array[Int32], Array[Int32]) {
  (
    PeekableGridDimension::measure_widths(records, config),
    PeekableGridDimension::measure_heights(records, config),
  )
}

///|
pub fn PeekableGridDimension::estimate(
  self : PeekableGridDimension,
  records : IterRecords,
  config : SpannedConfig,
) -> Unit {
  let (widths, heights) = PeekableGridDimension::measure(records, config)
  self.widths = widths
  self.heights = heights
}

///|
pub fn PeekableGridDimension::dimensions(
  self : PeekableGridDimension,
) -> (Array[Int32], Array[Int32]) {
  (self.widths.copy(), self.heights.copy())
}

///|
pub fn PeekableGridDimension::get_width(
  self : PeekableGridDimension,
  col : Int32,
) -> Int32 {
  self.widths[col]
}

///|
pub fn PeekableGridDimension::get_height(
  self : PeekableGridDimension,
  row : Int32,
) -> Int32 {
  self.heights[row]
}

///|
pub fn IterGridDimension::set_heights(
  self : IterGridDimension,
  heights : Array[Int32],
) -> Unit {
  self.heights = Some(heights.copy())
}

///|
pub extend PeekableGridDimension with Eq::{not_equal, equal}

///|
pub extend PeekableGridDimension with @debug.Debug::{to_repr}
