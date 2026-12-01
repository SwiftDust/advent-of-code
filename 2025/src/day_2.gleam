import gleam/int
import gleam/list
import gleam/regexp
import gleam/result
import gleam/string
import utils

pub fn main() {
  let input =
    utils.load_input(utils.Path("../input/2.txt"), ",")
    |> result.unwrap([])
  echo pt_1(input)
  echo pt_2(input)
}

fn pt_1(input: List(String)) {
  let result =
    list.fold(input, 0, fn(acc, x) {
      let re = case regexp.from_string("^(\\d+)\\1$") {
        Ok(re) -> re
        Error(_) -> panic as "Invalid regex"
      }

      let assert [start_str, end_str] = string.split(x, "-")
      let assert Ok(start) = int.parse(start_str)
      let assert Ok(end) = int.parse(end_str)
      let result = iterate(start, end, 0, re)
      acc + result
    })
}

fn pt_2(input: List(String)) {
  let result =
    list.fold(input, 0, fn(acc, x) {
      let re = case regexp.from_string("^(\\d+)\\1+$") {
        Ok(re) -> re
        Error(_) -> panic as "Invalid regex"
      }

      let assert [start_str, end_str] = string.split(x, "-")
      let assert Ok(start) = int.parse(start_str)
      let assert Ok(end) = int.parse(end_str)
      let result = iterate(start, end, 0, re)
      acc + result
    })
}

fn iterate(current: Int, end: Int, acc: Int, re: regexp.Regexp) {
  case current > end {
    True -> acc
    False -> {
      let str_num = int.to_string(current)

      let addend = case regexp.check(re, str_num) {
        True -> current
        False -> 0
      }
      iterate(current + 1, end, acc + addend, re)
    }
  }
}
