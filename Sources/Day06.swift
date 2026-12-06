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
        for third in grid[second]! where third == previous {
          found = true
          break secondLoop
        }
      }
      if found {
        return false
      } else {
        return true
      }
    }!
  }

  func getBorders(grid: [Int: Set<Int>]) -> [Set<Int>] {
    var previous = grid.first { $0.value.count == 2 }!.key
    var current = grid[previous]!.first!
    var border: Set<Int> = [previous]
    var borders: [Set<Int>] = []
    while borders.count < 4 {
      border.insert(current)
      let tmp = current
      if grid[current]!.count == 2 {
        borders.append(border)
        border = [current]
        current = grid[current]!.first { $0 != previous }!
      } else {
        current = findStraightNeighbour(current: current, previous: previous, grid: grid)
      }
      previous = tmp
    }
    return borders
  }

  func findBorderPiece(start: Int, neighbour: Int, grid: [Int: Set<Int>]) -> (Int, Int) {
    var previous = start
    var current = neighbour
    var offset = 1
    while grid[current]!.count != 3 {
      let tmp = current
      current = findStraightNeighbour(current: current, previous: previous, grid: grid)
      previous = tmp
      offset += 1
    }
    return (current, offset)
  }

  func getOffsets(id: Int, borders: [Set<Int>], touched: [Int], grid: [Int: Set<Int>]) -> [Int: Int]
  {
    var offsets: [Int: Int] = [:]
    for index in borders.indices where borders[index].contains(id) {
      offsets[index] = 0
    }
    if !offsets.isEmpty {
      return offsets
    }

    let neighbourA = grid[id]!.first!
    let neighbourB = findStraightNeighbour(current: id, previous: neighbourA, grid: grid)
    let neighbourC = grid[id]!.first { $0 != neighbourA && $0 != neighbourB }!
    let neighbourD = findStraightNeighbour(current: id, previous: neighbourC, grid: grid)
    for (neighbour, opposite) in [(neighbourA, neighbourB), (neighbourC, neighbourD)] {
      var (borderPiece, offset) = findBorderPiece(start: id, neighbour: neighbour, grid: grid)
      var index = borders.firstIndex { $0.contains(borderPiece) }!
      if !touched.isEmpty && !touched.contains(index) {
        (borderPiece, offset) = findBorderPiece(start: id, neighbour: opposite, grid: grid)
        index = borders.firstIndex { $0.contains(borderPiece) }!
      }
      offsets[index] = offset
    }
    return offsets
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

  func part2() throws -> Int {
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

    // Real coords
    // grid[1]! == 47,30
    // grid[2]! == 29,59
    // grid[3]! == 56,35

    // Coords for test data
    // grid[1]! == 11,20
    // grid[2]! == 10,22
    // grid[3]! == 12,20

    // Take a corner (a key in the grid with only 2 values)
    // Take any neighbour
    // Get next neighbour until you reach the next corner (only 2 neighbours)
    // While doing this, put each value in a set of border values
    // Take only border value left of the corner
    // Repeat until there are 4 sets with each the border values of 1 border side

    // Check if grid[1]! is in border set (only 3 neighbours/ or 2 for a corner)
    // If so, we already have the border; otherwise:
    // Get grid[1]!, take a neighbour A and get next until you get a border piece (only 3 neighbours)
    // Take grid[1]! and the neighbour used before (A), switch direction, and get next neighbour (B)
    // Take neighbour C of grid[1]! that is not one of the previous ones (A nor B)
    // Take grid[1]! and C and get next until you get a border piece (only 3 neighbours)

    // Now we know the offset
    // Check which border sets contain the two border values
    // Save the 2 border sets that we touched in vars

    // Do the same with grid[2]! and grid[3]!
    // If the border value is not in the same border set as it was grid[1]!,
    // start with grid[2/3]! again and go the other direction
    // We now should touch the same borders
    // And calculate/ figure out which is x and which y of the offset and plus or minus
    // Calculate the coordinate of the origin

    // Calculate the offset for grid[2026]!
    // Calculate the coord of grid[2026]!

    // Return coordinate of grid[2026]!
    // Test data: coordinate of grid[7]!

    // Return coordinate as one int (pad with 0 to get 2 digits each and remove comma)
    let borders = getBorders(grid: grid)

    var coords = [1: Point(47, 30), 2: Point(29, 59), 3: Point(56, 35)]
    var target = 2026
    if grid[target] == nil {
      coords = [1: Point(11, 20), 2: Point(10, 22), 3: Point(12, 20)]
      target = 7
    }

    let touched = Array(getOffsets(id: 1, borders: borders, touched: [], grid: grid).keys)
    if touched.count != 2 {
      throw DefaultError.message("grid[1]! touched \(touched.count) border sets")
    }

    var offsets: [Int: Point] = [:]
    for id in [1, 2, 3, target] {
      let values = getOffsets(id: id, borders: borders, touched: touched, grid: grid)
      guard let first = values[touched[0]], let second = values[touched[1]] else {
        throw DefaultError.message("grid[\(id)]! touched other border sets: \(values)")
      }
      offsets[id] = Point(first, second)
    }

    for swap in [false, true] {
      for sign in [Point(1, 1), Point(1, -1), Point(-1, 1), Point(-1, -1)] {
        var relative: [Int: Point] = [:]
        for (id, offset) in offsets {
          relative[id] = (swap ? Point(offset.y, offset.x) : offset) * sign
        }
        let origin = coords[1]! - relative[1]!
        if origin + relative[2]! == coords[2]! && origin + relative[3]! == coords[3]! {
          let coord = origin + relative[target]!
          return Int(String(format: "%02d%02d", coord.x, coord.y))!
        }
      }
    }
    return -1
  }

}
