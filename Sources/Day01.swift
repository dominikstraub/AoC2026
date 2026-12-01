import Foundation

struct Day01: AdventDay {
  var data: String

  func getValues() -> [Int] {
    data.split(separator: "\n").compactMap { line in
      return Int(line)
    }
  }

  func part1() -> Int {
    let values = getValues()
    var valueMap: [Int: Int] = [:]
    // print(values)
    for value in values {
      if valueMap[value] == nil {
        valueMap[value] = 1
      } else {
        valueMap[value]! += 1
      }

    }
    return valueMap.sorted { $0.value > $1.value }.prefix(3).map(\.key).reduce(1, *)

  }

  func part2() -> Int {
    let values = getValues()
    var valueMap: [Int: Int] = [:]
    // print(values)
    for value in values {
      if valueMap[value] == nil {
        valueMap[value] = 1
      } else {
        valueMap[value]! += 1
      }

    }
    return valueMap.sorted { $0.value < $1.value }.prefix(3).map(\.key).reduce(1, *)

  }
}
