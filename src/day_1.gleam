import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string
import utils.{type InputType}

pub fn main() {
  let input =
    utils.load_input(utils.Path("../input/1.txt"), "\r\n")
    |> result.unwrap([])

  utils.time(fn() { pt_1(input) })
  utils.time(fn() { pt_2(input) })
}

fn pt_1(input: List(String)) {
  let #(accumulator, zeroes) =
    list.fold(input, #(50, 0), fn(acc, x) {
      let code = string.split(x, "")
      let direction = get_direction(code)
      let offset =
        string.drop_start(x, 1)
        |> int.parse()
        |> result.unwrap(0)

      let acc_on_wheel = int.modulo(acc.0, 100)

      let pos = #(acc_on_wheel, acc.1)

      case pos {
        #(Ok(0), _) -> {
          #(acc.0 + direction * offset, acc.1 + 1)
        }
        _ -> {
          #(acc.0 + direction * offset, acc.1)
        }
      }
    })

  echo #(accumulator, zeroes).1
}

fn pt_2(input: List(String)) {
  let #(accumulator, zeroes) =
    list.fold(input, #(50, 0), fn(acc, x) {
      let code = string.split(x, "")
      let direction = get_direction(code)
      let offset =
        string.drop_start(x, 1)
        |> int.parse()
        |> result.unwrap(0)

      let acc_on_wheel =
        int.modulo(acc.0, 100)
        |> result.unwrap(0)

      iterate(acc_on_wheel, offset, direction, acc)
    })

  echo #(accumulator, zeroes).1
}

fn get_direction(list: List(String)) {
  case list {
    ["R", ..] -> 1
    ["L", ..] -> -1
    _ -> 0
  }
}

fn iterate(start_pos: Int, offset: Int, direction: Int, acc: #(Int, Int)) {
  case offset == 0 {
    True -> acc
    False -> {
      let new_pos =
        int.modulo(start_pos + direction, 100)
        |> result.unwrap(0)

      let new_zeroes = case new_pos == 0 {
        True -> acc.1 + 1
        False -> acc.1
      }

      iterate(new_pos, offset - 1, direction, #(new_pos, new_zeroes))
    }
  }
}
