import Foundation

struct Day04: AdventDay {
  var data: String

  func getValues() -> [String] {
    data.split(separator: "\n").compactMap { line in
      return String(line)
    }
  }

  func getValues2() -> String {
    data.replacing("\n", with: "")
  }

  func actualInstructions(instruction: String) -> Set<String> {
    let colors = "roygbv"
    var variations: Set<String> = []
    var merged = false
    for index in 0..<instruction.count {
      if instruction[index] == "?" {
        for color in colors {
          var instruction = instruction
          let ind = instruction.index(instruction.startIndex, offsetBy: index)
          instruction.replaceSubrange(ind...ind, with: String(color))
          variations.formUnion(actualInstructions(instruction: instruction))
          merged = true
        }
        break
      }
    }
    if merged == false {
      variations.insert(instruction)
    }
    return variations
  }

  func instructions(_ instruction: String, matchesCode code: String) throws -> Bool {
    let code = ".*\(code.replacingOccurrences(of: "?", with: ".")).*"
    let regex = try Regex(code)
    let instructions = actualInstructions(instruction: instruction)
    for instruction in instructions {
      var instruction = instruction
      let multiplyer = code.count / instruction.count
      if multiplyer > 0 {
        instruction = String(repeating: instruction, count: multiplyer + 1)
      }
      if instruction.wholeMatch(of: regex) != nil {
        return true
      }
    }
    return false
  }

  func part1() throws -> Int {
    let values = getValues()
    var count = 0
    for code in values {
      // print(code)
      var currentInstructions = ""
      for nextIndex in 0..<code.count {
        currentInstructions += String(code[nextIndex])
        if try instructions(currentInstructions, matchesCode: code) {
          count += currentInstructions.count
          break
        }
      }
    }
    return count
  }

  func part2() throws -> Int {
    let code = getValues2()
    var currentInstructions = ""
    for nextIndex in 0..<code.count {
      currentInstructions += String(code[nextIndex])
      if try instructions(currentInstructions, matchesCode: code) {
        return currentInstructions.count
      }
    }
    return -1
  }
}
