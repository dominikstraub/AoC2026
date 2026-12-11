import Testing

@testable import AdventOfCode

// # is an obstruction; no traces can pass through this tile.
// . is a damaged trace. A trace clearly was supposed to be here, but you can't tell what shape it needs to be.
// | is a vertical trace. It connects to the tiles above and below it.
// - is a horizontal trace. It connects to its left and right.
// The last four types of tiles are all corner-shaped traces:
// F connects to the tile below it and the tile to the right.
// 7 connects to the tile below it and the tile to the left.
// L connects to the tile above it and the tile to the right.
// J connects to the tile above it and the tile to the left.

// | takes 2 microseconds to print.
// - takes 3 microseconds to print.
// F takes 5 microseconds to print.
// 7 takes 7 microseconds to print.
// L takes 11 microseconds to print.
// J takes 13 microseconds to print.

// 1000x + 1y

struct Day09Tests {
  static let testData: [TestCase<Day09>] = [
    (
      input: """
      ...#..
      ......
      F...F.
      L..7..
      ......
      ...#..
      """,
      result1: 290521,
      result2: 662985
    ),
    (
      input: """
      F-7
      |#|
      L-J
      """,
      result1: 50104,
      result2: nil
    ),
    (
      input: """
      ..........
      .|.F..|...
      ..|....-..
      ...L.F-..J
      L...#...-.
      .....-...|
      ..7#L..|..
      |.........
      ..||..-.-.
      ..........
      """,
      result1: 1_853_455,
      result2: 2_663_193
    ),
  ]

  @Test(arguments: testData.part1())
  func testPart1(_ testCase: TestCase<Day09>) throws {
    #expect(try Day09(data: testCase.input).part1() == testCase.result1)
  }

  @Test(arguments: testData.part2())
  func testPart2(_ testCase: TestCase<Day09>) throws {
    #expect(try Day09(data: testCase.input).part2() == testCase.result2)
  }
}
