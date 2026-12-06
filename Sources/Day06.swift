import Foundation

struct Day06: AdventDay {
  var data: String

  func getValues() throws -> [Int: Set<Int>] {
    var manual: [Int: Set<Int>] = [:]
    for line in data.split(separator: "\n") {
      let parts = line.split(separator: "-")
      guard parts.count == 2, let lhs = Int(parts[0]) else {
        throw DefaultError.message("Can't parse line: \(line)")
      }
      manual[lhs] = Set(parts[1].split(separator: ",").compactMap { Int($0) })
    }
    return manual
  }

  func findStraightNeighbour(current: Int, previous: Int, grid: [Int: Set<Int>]) -> Int {
    return grid[current]!.first { first in
      // print("first: \(first)")
      if first == previous { return false }
      var found = false
      secondLoop: for second in grid[first]! {
        // print("second: \(second)")
        if second == current { continue }
        for third in grid[second]! {
          // print("third: \(third)")
          if third == previous {
            found = true
            break secondLoop
          }
        }
      }
      if found {
        return false
      } else {
        return true
      }
    }!
  }

  func part1() throws -> Int {
    let values = try getValues()
    // print(values)
    var grid: [Int: Set<Int>] = [:]
    for key in values.keys {
      for id in values[key]! {
        if grid[key] == nil {
          grid[key] = []
        }
        grid[key]!.insert(id)
        if grid[id] == nil {
          grid[id] = []
        }
        grid[id]!.insert(key)
      }
    }
    let sorted = grid.sorted { $0.value.count < $1.value.count }
    // print(sorted)

    let distance = Int(Double(grid.count).squareRoot()) / 2
    var current = sorted.first!.value.first!
    var previous = sorted.first!.key
    for _ in 1..<distance {
      let tmp = current
      current = findStraightNeighbour(current: current, previous: previous, grid: grid)
      previous = tmp
    }
    let next = findStraightNeighbour(current: current, previous: previous, grid: grid)
    let tmp = current
    current = grid[current]!.first {
      $0 != next && $0 != previous
    }!
    previous = tmp
    for _ in 1..<distance {
      let tmp = current
      current = findStraightNeighbour(current: current, previous: previous, grid: grid)
      previous = tmp
    }

    return current
  }
}
