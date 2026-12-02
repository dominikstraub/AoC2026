import Foundation

struct Day02: AdventDay {
  var data: String

  let waypoints = "roygbvroygbv"

  func getValues() -> String {
    return data.trimmingCharacters(in: .whitespacesAndNewlines)
  }

  func part1() throws -> Int {
    let values = getValues()
    // print("full input: \(values)")
    var index = waypoints.startIndex
    let secondIndex = waypoints.index(index, offsetBy: 5)
    var distance = 0
    for val in values {
      // print("current value: \(val)")
      guard var nextIndex = waypoints[waypoints.index(after: index)...].firstIndex(of: val) else {
        return -1
      }
      distance += waypoints.distance(from: index, to: nextIndex)
      // print("new distance: \(distance)")
      if nextIndex > secondIndex {
        nextIndex = waypoints.index(nextIndex, offsetBy: -6)
      }
      index = nextIndex
    }
    // print("full distance: \(distance)")
    return distance
  }
}
