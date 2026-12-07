import Foundation

struct Day07: AdventDay {
  var data: String

  enum Location: Hashable {
    case at(Point)
    case from(Point, String)
    case between(String, String)
    func resolve(instructions: Instructions) -> Point {
      switch self {
      case .at(let position):
        return position
      case .from(let offset, let origin):
        return instructions[origin]!.resolve(instructions: instructions) + offset
      case .between(let start, let end):
        return (instructions[start]!.resolve(instructions: instructions) + instructions[end]!
                  .resolve(instructions: instructions)) / 2
      }
    }
  }

  typealias Instructions = [String: Location]

  func getValues() throws -> Instructions {
    let atRegex =
      /(?<name>[A-Z]+) is at (?<positionX>[0-9]+),(?<positionY>[0-9]+)/
    let fromRegex =
      /(?<name>[A-Z]+) is (?<offsetX>(\+|-)[0-9]+),(?<offsetY>(\+|-)[0-9]+) from (?<origin>[A-Z]+)/
    let betweenRegex = /(?<name>[A-Z]+) is between (?<start>[A-Z]+) and (?<end>[A-Z]+)/

    var instructions: Instructions = [:]
    for line in data.split(separator: "\n") {
      if line.contains("at") {
        guard let match = line.firstMatch(of: atRegex) else {
          throw DefaultError.message("Can't parse line: \(line)")
        }
        instructions[String(match.output.name)] = Location.at(
          Point(Int(match.output.positionX)!, Int(match.output.positionY)!))
      } else if line.contains("from") {
        guard let match = line.firstMatch(of: fromRegex) else {
          throw DefaultError.message("Can't parse line: \(line)")
        }
        instructions[String(match.output.name)] = Location.from(
          Point(Int(match.output.offsetX)!, Int(match.output.offsetY)!), String(match.output.origin)
        )
      } else if line.contains("between") {
        guard let match = line.firstMatch(of: betweenRegex) else {
          throw DefaultError.message("Can't parse line: \(line)")
        }
        instructions[String(match.output.name)] = Location.between(
          String(match.output.start), String(match.output.end))
      } else {
        throw DefaultError.message("Can't parse line: \(line)")
      }

    }

    return instructions
  }

  func part1() throws -> Int {
    let instructions = try getValues()
    print(instructions)
    let result = instructions["SHOVEL"]!.resolve(instructions: instructions).asInt
    print(result)
    return result
  }
}
