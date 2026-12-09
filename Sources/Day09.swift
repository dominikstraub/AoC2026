import Foundation

struct Day09: AdventDay {
  var data: String

  enum Tile: String, CustomStringConvertible {
    case obstruction = "#"
    case damaged = "."
    case vertical = "|"
    case horizontal = "-"
    case belowRight = "F"
    case belowLeft = "7"
    case aboveRight = "L"
    case aboveLeft = "J"

    var description: String { rawValue }
  }

  struct Board {
    var value: [Point: Tile] = [:]
    var maxX: Int = 0
    var maxY: Int = 0
  }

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

  func solveTile(position: Point, board: Board) -> Tile {
    // TODO:
    return .damaged
  }

  let neighbours: Set<Point> = [
    Point(-1, -1), Point(0, -1), Point(1, -1),
    Point(-1, 0), Point(1, 0),
    Point(-1, 1), Point(0, 1), Point(1, 1),
  ]

  func solveNeighbourTiles(position: Point, board: Board) -> Board {
    var board = board
    for neighbourOffset in neighbours {
      let neighbour = position + neighbourOffset
      board.value[neighbour] = solveTile(position: neighbour, board: board)
    }
    return Board(value: [position: .damaged])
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
    while let next = changed.first {
      for (position, tile) in solveNeighbourTiles(position: next, board: board).value {
        board.value[position] = tile
      }
    }
    return board
  }

  func calculatePrintTime(board: Board) -> Int {
    // TODO:
    return -1
  }

  func part1() throws -> Int {
    let board = try getValues()
    print(board)
    print()
    printMap(board.value, emptyValue: .damaged)
    print()
    printMap(repaired(board: board).value, emptyValue: .damaged)
    print()
    return calculatePrintTime(board: repaired(board: board))
  }
}
