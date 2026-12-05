import Foundation

struct Day05: AdventDay {
  var data: String

  func getValues() -> Set<String> {
    Set(
      data.split(whereSeparator: \.isWhitespace).map(String.init))
  }

  func calcNumber(combo: [String]) -> Int {
    var number = 0
    for button in combo {
      switch button {
      case /\[\d\]/:
        // print("A: \(button)")
        if let match = button.firstMatch(of: /\[(\d)\]/), let value = Int(match.1) {
          if number == 0 {
            number = value
          } else if let newNumber = Int("\(number)\(value)") {
            number = newNumber
          }
        }
      case /\[\*\d\]/:
        // print("*A: \(button)")
        if let match = button.firstMatch(of: /\[\*(\d)\]/), let value = Int(match.1) {
          if number != 0 {
            number *= value
          }
        }
      case /\[\/\d\]/:
        // print("/A: \(button)")
        if let match = button.firstMatch(of: /\[\/(\d)\]/), let value = Int(match.1) {
          if number != 0 {
            number /= value
          }
        }
      case /\[\d->\d\]/:
        // print("A->B: \(button)")
        if let match = button.firstMatch(of: /\[(\d)->(\d)\]/), let valueA = Int(match.1),
          let valueB = Int(match.2)
        {
          number = Int("\(number)".replacingOccurrences(of: "\(valueA)", with: "\(valueB)"))!
        }
      case "[oct]":
        // print("oct: \(button)")
        number = Int(String(number, radix: 8))!
      case "[bksp]":
        // print("bksp: \(button)")
        if number < 10 {
          number = 0
        } else {
          var str = "\(number)"
          str.removeLast()
          number = Int(str)!
        }
      default:
        return -1
      }
    }
    return number
  }

  func part1() -> Int {
    let buttons = getValues()
    var results = Set<Int>()
    for a in buttons {
      results.insert(calcNumber(combo: [a]))
      for b in buttons {
        results.insert(calcNumber(combo: [a, b]))
        for c in buttons {
          results.insert(calcNumber(combo: [a, b, c]))
        }
      }
    }
    return results.reduce(0, +)
  }
}
