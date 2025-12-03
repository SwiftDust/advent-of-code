//// Utility functions for Advent of Code

import gleam/float
import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string
import gleam/time/timestamp
import gleam/uri
import simplifile

pub type InputType {
  Uri(uri.Uri)
  Path(String)
}

pub fn load_input(
  input: InputType,
  separator: String,
) -> Result(List(String), String) {
  case input {
    Uri(uri) -> todo as "URL reading isn't implemented yet"
    Path(string) -> parse_file(string, separator)
  }
}

fn parse_file(
  file_path: String,
  separator: String,
) -> Result(List(String), String) {
  case simplifile.read(file_path) {
    Ok(contents) ->
      Ok(
        contents
        |> string.split(separator)
        |> list.filter(fn(x) { x != "" }),
      )

    Error(err) ->
      Error("Failed to read file: " <> simplifile.describe_error(err))
  }
}

pub fn time(f: fn() -> _) {
  let start = timestamp.unix_epoch
  let result = f()
  let end = timestamp.unix_epoch
  echo "Time taken: "
    <> float.to_string(
      timestamp.to_unix_seconds(end) -. timestamp.to_unix_seconds(start),
    )
    <> "ms"
}
