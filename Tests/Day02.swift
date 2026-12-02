import Testing

@testable import AdventOfCode

struct Day02Tests {
  let testData = [
    (
      input: """
      obbvb
      """,
      result1: 16,
      result2: -1
    ),
    (
      input: """
      roygbv
      """,
      result1: 11,
      result2: -1
    ),
    (
      input: """
      vbgyor
      """,
      result1: 30,
      result2: -1
    ),
    (
      input: """
      vvvvvv
      """,
      result1: 35,
      result2: -1
    ),
    (
      input: """
      rybryb
      """,
      result1: -1,
      result2: 32
    ),
    (
      input: """
      vrvbvg
      """,
      result1: -1,
      result2: 33
    ),
    (
      input: """
      groovyyoyo
      """,
      result1: -1,
      result2: 55
    ),
    (
      input: """
      roygbvroygbvroygbv
      """,
      result1: -1,
      result2: 103
    ),
  ]

  @Test func testPart1() async throws {
    for testDataEl in testData {
      if testDataEl.result1 == -1 { continue }
      let challenge = Day02(data: testDataEl.input)
      #expect(try challenge.part1() == testDataEl.result1)
    }
  }

  @Test func testPart2() async throws {
    for testDataEl in testData {
      if testDataEl.result2 == -1 { continue }
      let challenge = Day02(data: testDataEl.input)
      #expect(try challenge.part2() == testDataEl.result2)
    }
  }
}
