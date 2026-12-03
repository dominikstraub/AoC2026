import Testing

@testable import AdventOfCode

struct Day03Tests {
  let testData = [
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
  ]

  @Test func testPart1() async {
    for testDataEl in testData {
      if testDataEl.result1 == -1 { continue }
      let challenge = Day03(data: testDataEl.input)
      #expect(challenge.part1() == testDataEl.result1)
    }
  }

  @Test func testPart2() async throws {
    for testDataEl in testData {
      if testDataEl.result2 == -1 { continue }
      let challenge = Day03(data: testDataEl.input)
      #expect(try challenge.part2() == testDataEl.result2)
    }
  }
}
