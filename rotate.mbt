///|
/// Rotate the records while keeping formatting attached to table coordinates.
/// Use `Reverse::rows(0)` to reverse row order without rotating columns.
#derive(Eq, Debug)
pub(all) enum Rotate {
  Left
  Right
}

///|
/// Rotate table contents by a quarter turn.
///
/// ```mbt check
/// test {
///   let table = @tabular.Table::from_rows([["a", "b"], ["c", "d"]])
///   table.rotate(@tabular.Rotate::Left) |> ignore
///   assert_eq(table.rows, [["b", "d"], ["a", "c"]])
/// }
/// ```
pub fn Table::rotate(self : Table, rotation : Rotate) -> Table {
  let records = @papergrid.IterRecords::new(self.rows)
  let row_count = records.count_rows()
  let col_count = records.count_cols()
  self.rows = match rotation {
    Left =>
      Array::makei(col_count, row => {
        Array::makei(row_count, col => {
          records.get_cell(col, col_count - row - 1)
        })
      })
    Right =>
      Array::makei(col_count, row => {
        Array::makei(row_count, col => {
          records.get_cell(row_count - col - 1, row)
        })
      })
  }
  self.finish_legacy_change()
}

///|
pub extend Rotate with Eq::{not_equal, equal}

///|
pub extend Rotate with @debug.Debug::{to_repr}
