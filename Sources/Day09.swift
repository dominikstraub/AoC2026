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

  var connections: Set<Point> {
    switch self {
    case .obstruction: []
    case .damaged: []
    case .vertical: [above, below]
    case .horizontal: [left, right]
    case .belowRight: [below, right]
    case .belowLeft: [below, left]
    case .aboveRight: [above, right]
    case .aboveLeft: [above, left]
    }
  }

  var description: String { rawValue }
}

struct Board {
  var value: [Point: Tile] = [:]
  var maxX: Int = 0
  var maxY: Int = 0
}

struct Circuit {
  var board: Board
  var options: [Point: Set<Tile>] = [:]
  var parent: [Point: Point] = [:]
  var size: [Point: Int] = [:]
  var ends: [Point: Set<Point>] = [:]

  init(board: Board) {
    self.board = board
    for (position, tile) in board.value {
      if tile == .damaged {
        options[position] = connectorsOption
      }
      for offset in [right, below]
      where tile.connections.contains(offset) && board.value[position + offset] != .damaged {
        connect(position, position + offset)
      }
    }
    for (position, tile) in board.value {
      for offset in tile.connections where board.value[position + offset] == .damaged {
        ends[root(of: position), default: []].insert(position + offset)
      }
    }
  }

  func tiles(at position: Point) -> Set<Tile> {
    switch board.value[position] {
    case .damaged: options[position] ?? []
    case .some(let tile): [tile]
    case .none: [.obstruction]
    }
  }

  func root(of position: Point) -> Point {
    var position = position
    while let next = parent[position] {
      position = next
    }
    return position
  }

  mutating func connect(_ a: Point, _ b: Point) {
    var rootA = root(of: a)
    var rootB = root(of: b)
    if rootA == rootB {
      return
    }
    if size[rootA, default: 1] < size[rootB, default: 1] {
      swap(&rootA, &rootB)
    }
    parent[rootB] = rootA
    size[rootA, default: 1] += size[rootB, default: 1]
    ends[rootA, default: []].formUnion(ends.removeValue(forKey: rootB) ?? [])
  }

  func closesLoop(tile: Tile, position: Point) -> Bool {
    let placed = tile.connections.map { position + $0 }.filter { board.value[$0] != .damaged }
    return placed.count == 2 && root(of: placed[0]) == root(of: placed[1])
  }

  mutating func add(tile: Tile, position: Point) {
    board.value[position] = tile
    options[position] = nil
    for offset in tile.connections {
      if board.value[position + offset] == .damaged {
        ends[position, default: []].insert(position + offset)
      } else {
        connect(position, position + offset)
      }
    }
    ends[root(of: position)]?.remove(position)
  }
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

  func candidates(position: Point, circuit: Circuit, isLast: Bool) -> Set<Tile> {
    return circuit.tiles(at: position).filter { tile in
      (isLast || !circuit.closesLoop(tile: tile, position: position))
        && neighbours.allSatisfy { offset in
          let neighbour = position + offset
          let back = position - neighbour
          let connects = tile.connections.contains(offset)
          return circuit.tiles(at: neighbour).contains { $0.connections.contains(back) == connects }
        }
    }
  }

  func solved(circuit: Circuit, pending: Deque<Point>) -> Board? {
    var circuit = circuit
    var pending = pending
    while let position = pending.popFirst() {
      guard circuit.board.value[position] == .damaged else { continue }
      let tiles = candidates(
        position: position, circuit: circuit, isLast: circuit.options.count == 1)
      if tiles.isEmpty {
        return nil
      }
      if tiles.count == 1, let tile = tiles.first {
        circuit.add(tile: tile, position: position)
        pending.append(contentsOf: neighbours.map { position + $0 })
        pending.append(contentsOf: circuit.ends[circuit.root(of: position)] ?? [])
      } else if tiles != circuit.options[position] {
        circuit.options[position] = tiles
        pending.append(contentsOf: neighbours.map { position + $0 })
      }
    }

    guard
      let guess = circuit.options.min(by: {
        ($0.value.count, $0.key.y, $0.key.x) < ($1.value.count, $1.key.y, $1.key.x)
      })
    else {
      let roots = Set(
        circuit.board.value.filter { $0.value != .obstruction }.keys.map { circuit.root(of: $0) })
      return roots.count == 1 ? circuit.board : nil
    }
    for tile in guess.value.sorted(by: { $0.rawValue < $1.rawValue }) {
      var next = circuit
      next.add(tile: tile, position: guess.key)
      let pending = Deque(
        neighbours.map { guess.key + $0 } + (next.ends[next.root(of: guess.key)] ?? []))
      if let board = solved(circuit: next, pending: pending) {
        return board
      }
    }
    return nil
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

  func part2() throws -> Int {
    let circuit = Circuit(board: repaired(board: try getValues()))
    let pending = Deque(circuit.options.keys.sorted { ($0.y, $0.x) < ($1.y, $1.x) })
    guard let board = solved(circuit: circuit, pending: pending)
    else { throw DefaultError.message("no solution found") }
    return calculatePrintTime(board: board)
  }
}
