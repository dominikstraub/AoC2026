import Foundation

struct Day04: AdventDay {
  var data: String

  func getValues() -> [[String.Element]] {
    data.split(separator: "\n").compactMap { Array($0) }
  }

  func getValues2() -> [String.Element] {
    Array(data.replacing("\n", with: ""))
  }

  func fits(_ chars: [Character], repeatLength: Int) -> Bool {
    var pattern = [Character?](repeating: nil, count: repeatLength)
    for (position, char) in chars.enumerated() {
      if char == "?" {
        continue
      }
      let slot = position % repeatLength
      if let known = pattern[slot] {
        if known != char {
          return false
        }
      } else {
        pattern[slot] = char
      }
    }
    return true
  }

  func part1() -> Int {
    let values = getValues()
    var count = 0
    for code in values {
      for length in 1...code.count where fits(code, repeatLength: length) {
        count += length
        break
      }
    }
    return count
  }

  func part2() -> Int {
    let chars = getValues2()
    for length in 1...chars.count where fits(chars, repeatLength: length) {
      return length
    }
    return -1
  }
}
