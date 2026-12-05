import Foundation

struct Day05: AdventDay {
  var data: String

  func getValues() -> Set<String> {
    Set(
      data.split(whereSeparator: \.isWhitespace).map(String.init))
  }

  func calcNumber(combo: [String], _ number: Int = 0) -> Int {
    var number = number
    for button in combo {
      switch button {
      case /\[\d\]/:
        // print("A: \(button)")
        if let match = button.firstMatch(of: /\[(\d)\]/), let value = Int(match.1) {
          if number == 0 {
            number = value
          } else if let newNumber = Int("\(number)\(value)"), newNumber < 10000 {
            number = newNumber
          }
        }
      case /\[\*\d\]/:
        // print("*A: \(button)")
        if let match = button.firstMatch(of: /\[\*(\d)\]/), let value = Int(match.1) {
          if number != 0 {
            let newNumber = number * value
            if newNumber < 10000 {
              number = newNumber
            }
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
        let newNumber = Int(String(number, radix: 8))!
        if newNumber < 10000 {
          number = newNumber
        }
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

  func part2() -> Int {
    let buttons = getValues()
    var numbers = [Bool](repeating: false, count: 10_000)
    numbers[0] = true
    var tmp = [0]
    var sum = 0
    while !tmp.isEmpty {
      var next: [Int] = []
      for number in tmp {
        for button in buttons {
          let result = calcNumber(combo: [button], number)
          if !numbers[result] {
            numbers[result] = true
            sum += result
            next.append(result)
          }
        }
      }
      tmp = next
    }
    return sum
  }

}
