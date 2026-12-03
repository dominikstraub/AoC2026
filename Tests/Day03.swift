import Testing

@testable import AdventOfCode

struct Day03Tests {
  static let testData: [TestCase] = [
    (
      input: """
      #...#
      .....
      .....
      .....
      #...#
      """,
      result1: 1,
      result2: -1
    ),
    (
      input: """
      .#..#
      .....
      .....
      .#..#
      .....
      """,
      result1: 1,
      result2: -1
    ),
    (
      input: """
      .....
      .....
      .##..
      .##..
      .....
      """,
      result1: 1,
      result2: -1
    ),
    (
      input: """
      #.###
      .##.#
      ##.##
      .#.#.
      .##.#
      """,
      result1: 1,
      result2: -1
    ),
    (
      input: """
      #..#
      .##.
      .##.
      #..#
      """,
      result1: 2,
      result2: -1
    ),
    (
      input: """
      #...#
      .....
      ..#.#
      .....
      #.#.#
      """,
      result1: 2,
      result2: -1
    ),
    (
      input: """
      #...#..
      .......
      ..#...#
      .......
      #...#..
      .......
      ..#...#
      """,
      result1: 2,
      result2: -1
    ),
    (
      input: """
      .##..
      .##.#
      .....
      #.##.
      ..##.
      """,
      result1: 2,
      result2: -1
    ),
    (
      input: """
      #.#.#
      .....
      #.#.#
      .....
      #.#.#
      """,
      result1: 5,
      result2: -1
    ),
    (
      input: """
      #####
      #####
      #####
      #####
      #####
      """,
      result1: 30,
      result2: -1
    ),
    (
      input: """
      #...#
      .....
      .....
      .....
      #...#
      """,
      result1: -1,
      result2: 1
    ),
    (
      input: """
      .#...
      ....#
      .....
      #....
      ...#.
      """,
      result1: -1,
      result2: 1
    ),
    (
      input: """
      ..#..
      .....
      #...#
      .....
      ..#..
      """,
      result1: -1,
      result2: 1
    ),
    (
      input: """
      ....#..
      .......
      #......
      .......
      ......#
      .......
      ..#....
      """,
      result1: -1,
      result2: 1
    ),
    (
      input: """
      #..#..#
      .......
      .......
      #..#..#
      .......
      .......
      #..#..#
      """,
      result1: -1,
      result2: 6
    ),
    (
      input: """
      ..#....
      ....#..
      .#....#
      ...#...
      #....#.
      ..#....
      ....#..
      """,
      result1: -1,
      result2: 6
    ),
    (
      input: """
      #.###
      .##.#
      ##.##
      .#.#.
      .##.#
      """,
      result1: -1,
      result2: 5
    ),
    (
      input: """
      #######
      #######
      #######
      #######
      #######
      #######
      #######
      """,
      result1: -1,
      result2: 196
    ),
  ]

  @Test(arguments: testData.part1)
  func testPart1(_ testCase: TestCase) {
    #expect(Day03(data: testCase.input).part1() == testCase.result1)
  }

  @Test(arguments: testData.part2)
  func testPart2(_ testCase: TestCase) {
    #expect(Day03(data: testCase.input).part2() == testCase.result2)
  }
}
