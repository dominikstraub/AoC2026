import Foundation

enum Tile: String, CustomStringConvertible {
  case obstruction = "#"
  case damaged = "."
  case vertical = "|"
  case horizontal = "-"
  case belowRight = "F"
  case belowLeft = "7"
  case aboveRight = "L"
  case aboveLeft = "J"

  var baseTime: Int {
    switch self {
    case .obstruction: 0
    case .damaged: 0
    case .vertical: 2
    case .horizontal: 3
    case .belowRight: 5
    case .belowLeft: 7
    case .aboveRight: 11
    case .aboveLeft: 13
    }
  }

  var description: String { rawValue }
}

struct Board {
  var value: [Point: Tile] = [:]
  var maxX: Int = 0
  var maxY: Int = 0
}

let connectorsOption: Set<Tile> = [
  .aboveLeft, .aboveRight, .belowLeft, .belowRight, .vertical, .horizontal,
]

let below = Point(0, 1)
let right = Point(1, 0)
let left = Point(-1, 0)
let above = Point(0, -1)

let neighbours: Set<Point> = [
  above,
  left, right,
  below,
]

struct Day09: AdventDay {
  var data: String

  func getValues() throws -> Board {
    var board = Board()
    for (y, line) in data.split(separator: "\n").enumerated() {
      if y > board.maxY {
        board.maxY = y
      }
      for (x, character) in line.enumerated() {
        if x > board.maxX {
          board.maxX = x
        }
        board.value[Point(x, y)] = Tile(rawValue: String(character))
      }
    }
    return board
  }

  func canBeConnected(position: Point, neighbour: Point, board: Board) -> Bool {
    let neighbourOffset = position - neighbour
    switch board.value[neighbour] {
    case .damaged:
      return true
    case .belowRight:
      if neighbourOffset == below
        || neighbourOffset == right
      {
        return true
      }
    case .belowLeft:
      if neighbourOffset == below
        || neighbourOffset == left
      {
        return true
      }
    case .aboveRight:
      if neighbourOffset == above
        || neighbourOffset == right
      {
        return true
      }
    case .aboveLeft:
      if neighbourOffset == above
        || neighbourOffset == left
      {
        return true
      }
    case .vertical:
      if neighbourOffset == above
        || neighbourOffset == below
      {
        return true
      }
    case .horizontal:
      if neighbourOffset == left
        || neighbourOffset == right
      {
        return true
      }
    case .obstruction:
      return false
    case .none:
      return false
    }
    return false
  }

  func solveTile(position: Point, board: Board) -> Tile? {
    var connectable: Set<Point> = []
    for neighbourOffset in neighbours {
      let neighbour = position + neighbourOffset
      if canBeConnected(position: position, neighbour: neighbour, board: board) {
        connectable.insert(neighbour)
      }
    }

    if connectable.count > 2 {
      let connectors = connectable.filter { connectorsOption.contains(board.value[$0]!) }
      connectable = connectors
    }

    if connectable.count == 2 {
      if connectable.contains(position + below)
        && connectable.contains(position + right)
      {
        return .belowRight
      }
      if connectable.contains(position + below)
        && connectable.contains(position + left)
      {
        return .belowLeft
      }
      if connectable.contains(position + above)
        && connectable.contains(position + right)
      {
        return .aboveRight
      }
      if connectable.contains(position + above)
        && connectable.contains(position + left)
      {
        return .aboveLeft
      }
      if connectable.contains(position + below)
        && connectable.contains(position + above)
      {
        return .vertical
      }
      if connectable.contains(position + right)
        && connectable.contains(position + left)
      {
        return .horizontal
      }
      return nil
    } else {
      return nil
    }
  }

  func solveNeighbourTiles(position: Point, board: Board) -> Board {
    var newBoard = Board(value: [:])
    for neighbourOffset in neighbours {
      let neighbour = position + neighbourOffset
      if board.value[neighbour] == .damaged {
        if let newTile = solveTile(position: neighbour, board: board) {
          newBoard.value[neighbour] = newTile
        }
      }
    }
    return newBoard
  }

  func repaired(board: Board) -> Board {
    var board = board
    var changed: Set<Point> = Set()
    if board.value[Point(0, 0)] == .damaged {
      board.value[Point(0, 0)] = .belowRight
      changed.insert(Point(0, 0))
    }
    if board.value[Point(board.maxX, 0)] == .damaged {
      board.value[Point(board.maxX, 0)] = .belowLeft
      changed.insert(Point(board.maxX, 0))
    }
    if board.value[Point(0, board.maxY)] == .damaged {
      board.value[Point(0, board.maxY)] = .aboveRight
      changed.insert(Point(0, board.maxY))
    }
    if board.value[Point(board.maxX, board.maxY)] == .damaged {
      board.value[Point(board.maxX, board.maxY)] = .aboveLeft
      changed.insert(Point(board.maxX, board.maxY))
    }
    for (position, tile) in board.value {
      if tile != .damaged {
        changed.insert(position)
      }
    }
    while let next = changed.first {
      changed.remove(next)
      for (position, tile) in solveNeighbourTiles(position: next, board: board).value {
        board.value[position] = tile
        changed.insert(position)
      }
    }
    return board
  }

  func calculatePrintTime(board: Board) -> Int {
    return board.value.reduce(0) { current, entry in
      let (position, tile) = entry
      return current + ((1 + position.y + (1000 * position.x)) * tile.baseTime)
    }
  }

  func part1() throws -> Int {
    return calculatePrintTime(board: repaired(board: try getValues()))
  }
}
