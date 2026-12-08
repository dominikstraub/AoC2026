import Foundation

struct Day08: AdventDay {
  var data: String

  func getValues() throws -> (seed: String, start: Int, length: Int) {
    let parts = data.split(separator: "\n").compactMap {
      return $0.split(separator: ": ")[1]
    }
    return (seed: String(parts[0]), start: Int(parts[1])!, length: Int(parts[2])!)
  }

  func nextStep(password: String, step: Int) -> String {
    return password + password[step..<(step + (step + 1))].reversed()
  }

  func part1() throws -> String {
    let values = try getValues()
    // print(values)
    var password = values.seed
    let start = values.start
    let length = values.length
    var step = 0
    while password.count < start + length {
      password = nextStep(password: password, step: step)
      // print(password)
      step += 1
    }
    // print(password)

    return String(password[(start - 1)..<((start - 1) + length)])
  }

  func part2() throws -> String {
    let values = try getValues()
    // print(values)
    var password = values.seed
    let start = values.start + 100000000000000
    let length = values.length
    var step = 0
    while password.count < start + length {
      password = nextStep(password: password, step: step)
      // print(password)
      step += 1
    }
    // print(password)

    return String(password[(start - 1)..<((start - 1) + length)])
  }
}
