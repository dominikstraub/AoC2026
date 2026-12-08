import Foundation

struct Day07: AdventDay {
  var data: String

  enum Location: Hashable {
    case at(Point)
    case from(Point, String)
    case between(String, String)
    case left(String, String)
    case right(String, String)
    func resolve(instructions: Instructions, used: Set<String>) -> Point? {
      switch self {
      case .at(let position):
        return position
      case .from(let offset, let origin):
        // print(origin)
        if used.contains(origin) {
          return nil
        }
        guard
          let resolvedOrigin = instructions[origin]?.lazy.compactMap({
            $0.resolve(instructions: instructions, used: used.union([origin]))
          }).first
        else { return nil }
        return resolvedOrigin + offset
      case .between(let start, let end):
        // print(start)
        // print(end)
        if used.contains(start) {
          return nil
        }
        if used.contains(end) {
          return nil
        }
        guard
          let resolvedStart = instructions[start]?.lazy.compactMap({
            $0.resolve(instructions: instructions, used: used.union([start]))
          }).first
        else { return nil }
        guard
          let resolvedEnd = instructions[end]?.lazy.compactMap({
            $0.resolve(instructions: instructions, used: used.union([end]))
          }).first
        else { return nil }
        return (resolvedStart + resolvedEnd) / 2
      case .left(let middle, let end):
        // print(middle)
        // print(end)
        if used.contains(middle) {
          return nil
        }
        if used.contains(end) {
          return nil
        }
        guard
          let resolvedMiddle = instructions[middle]?.lazy.compactMap({
            $0.resolve(instructions: instructions, used: used.union([middle]))
          }).first
        else { return nil }
        guard
          let resolvedEnd = instructions[end]?.lazy.compactMap({
            $0.resolve(instructions: instructions, used: used.union([end]))
          }).first
        else { return nil }
        return resolvedMiddle - (resolvedEnd - resolvedMiddle)
      case .right(let start, let middle):
        // print(start)
        // print(middle)
        if used.contains(start) {
          return nil
        }
        if used.contains(middle) {
          return nil
        }
        guard
          let resolvedStart = instructions[start]?.lazy.compactMap({
            $0.resolve(instructions: instructions, used: used.union([start]))
          }).first
        else { return nil }
        guard
          let resolvedMiddle = instructions[middle]?.lazy.compactMap({
            $0.resolve(instructions: instructions, used: used.union([middle]))
          }).first
        else { return nil }
        return resolvedMiddle + (resolvedMiddle - resolvedStart)
      }
    }
  }

  typealias Instructions = [String: Set<Location>]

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
        if instructions[String(match.output.name)] == nil {
          instructions[String(match.output.name)] = []
        }
        instructions[String(match.output.name)]!.insert(
          Location.at(
            Point(Int(match.output.positionX)!, Int(match.output.positionY)!)))
      } else if line.contains("from") {
        guard let match = line.firstMatch(of: fromRegex) else {
          throw DefaultError.message("Can't parse line: \(line)")
        }
        if instructions[String(match.output.name)] == nil {
          instructions[String(match.output.name)] = []
        }
        instructions[String(match.output.name)]!.insert(
          Location.from(
            Point(Int(match.output.offsetX)!, Int(match.output.offsetY)!),
            String(match.output.origin)
          ))

        if instructions[String(match.output.origin)] == nil {
          instructions[String(match.output.origin)] = []
        }
        instructions[String(match.output.origin)]!.insert(
          Location.from(
            -Point(Int(match.output.offsetX)!, Int(match.output.offsetY)!),
            String(match.output.name)
          ))
      } else if line.contains("between") {
        guard let match = line.firstMatch(of: betweenRegex) else {
          throw DefaultError.message("Can't parse line: \(line)")
        }
        if instructions[String(match.output.name)] == nil {
          instructions[String(match.output.name)] = []
        }
        instructions[String(match.output.name)]!.insert(
          Location.between(
            String(match.output.start), String(match.output.end)))

        if instructions[String(match.output.start)] == nil {
          instructions[String(match.output.start)] = []
        }
        instructions[String(match.output.start)]!.insert(
          Location.left(
            String(match.output.name), String(match.output.end)))

        if instructions[String(match.output.end)] == nil {
          instructions[String(match.output.end)] = []
        }
        instructions[String(match.output.end)]!.insert(
          Location.right(
            String(match.output.start), String(match.output.name)))
      } else {
        throw DefaultError.message("Can't parse line: \(line)")
      }

    }

    return instructions
  }

  func part1() throws -> Int {
    let instructions = try getValues()
    // print(instructions)
    guard
      let resolvedShovel = instructions["SHOVEL"]?.lazy.compactMap({
        $0.resolve(instructions: instructions, used: ["SHOVEL"])
      }).first
    else { throw DefaultError.message("no solution found") }
    return resolvedShovel.asInt
  }

  func part2() throws -> Int {
    let instructions = try getValues()
    // print(instructions)
    guard
      let resolvedX = instructions["X"]?.lazy.compactMap({
        $0.resolve(instructions: instructions, used: ["X"])
      }).first
    else { throw DefaultError.message("no solution found") }
    // print(resolvedX)
    return resolvedX.asInt
  }
}
