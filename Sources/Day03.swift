import Foundation

struct Day03: AdventDay {
  let field: Set<Point>
  let maxX: Int
  let maxY: Int

  init(data: String) {
    var field: Set<Point> = []
    var maxX = 0
    var maxY = 0
    for (yIndex, row) in data.split(separator: "\n").enumerated() {
      for (xIndex, value) in row.enumerated() where value == "#" {
        field.insert(Point(xIndex, yIndex))
        maxX = max(maxX, xIndex)
        maxY = max(maxY, yIndex)
      }
    }
    self.field = field
    self.maxX = maxX
    self.maxY = maxY
  }

  func topLeftCornerCount(position: Point) -> Int {
    if position.x == maxX || position.y == maxY { return 0 }
    var count = 0
    for xIndex in (position.x + 1)...maxX where field.contains(Point(xIndex, position.y)) {
      for yIndex in (position.y + 1)...maxY
      where field.contains(Point(position.x, yIndex)) && xIndex - position.x == yIndex - position.y
        && field.contains(Point(xIndex, yIndex))
      {
        count += 1
      }
    }
    return count
  }

  func topLeftCornerRotatingCount(position: Point) -> Int {
    if position.x == maxX || position.y == maxY { return 0 }
    var count = 0
    for xIndex in (position.x + 1)...maxX {
      for yIndex in (position.y)...maxY
      where field.contains(Point(xIndex, yIndex)) {
        let third = Point(xIndex - (yIndex - position.y), yIndex + (xIndex - position.x))
        if field.contains(third)
          && field.contains(Point(third.x - (xIndex - position.x), third.y - (yIndex - position.y)))
        {
          count += 1
        }
      }
    }
    return count
  }

  func part1() -> Int {
    field.reduce(0) { $0 + topLeftCornerCount(position: $1) }
  }

  func part2() -> Int {
    field.reduce(0) { $0 + topLeftCornerRotatingCount(position: $1) }
  }
}
