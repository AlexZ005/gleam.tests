import etch/command
import etch/terminal
import etch/style
import etch/stdout.{execute}
import gleam/erlang/process
import gleam/int
import gleam/list

pub fn main() {
  execute([
    command.EnterRaw,
    command.EnterAlternateScreen,
    command.HideCursor,
    command.Clear(terminal.All),
  ])

  run_animation(0)
}

fn run_animation(frame: Int) {
  let header = [
    command.Clear(terminal.All),
    command.MoveTo(10, 2),
    command.SetForegroundColor(style.Magenta),
    command.Print("--- GLEAM REAL-TIME MONITOR ---"),
  ]

  // Generate the "drops"
  let drops = list.map(list.range(1, 15), fn(i) {
    let x = i * 5
    let y = {frame + i} % 20 + 4
    
    [
      command.MoveTo(x, y),
      command.SetForegroundColor(style.Green),
      command.Print(int.to_string(int.random(2)))
    ]
  }) |> list.flatten

  // Combine and execute
  execute(list.append(header, drops))
  
  process.sleep(100)

  // Use 'case' instead of 'if'
  case frame < 100 {
    True -> run_animation(frame + 1)
    False -> run_animation(0)
  }
}
