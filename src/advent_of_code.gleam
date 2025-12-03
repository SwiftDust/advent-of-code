//// Utility functions for Advent of Code
import gleam/string
import gleam/io
import gleam/uri
import gleam/int
import gleam/result
import gleam/list
import simplifile
import day_1

pub type InputType {
  Uri(uri.Uri)
  Path(String)
}

pub fn main() {
  day_1.main()
}

pub fn load_input(input: InputType, separator: String) -> Result(List(String), a) {
  case input {
    Uri(uri) -> todo as "URL reading isn't implemented yet"
    Path(string) -> Ok(parse_file(string, separator))
  }
}

fn parse_file(file_path: String, separator: String) -> List(String) {
  case simplifile.read(file_path) {
    Ok(result) -> {
      result.unwrap(Ok(result), "")
      |> string.split(separator)
      |> list.filter(fn(x) { x != "" })
    }
    Error(err) -> [result.unwrap(Error(err), 0) |> int.to_string]
  }
}
