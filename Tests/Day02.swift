import Testing

@testable import AdventOfCode

struct Day02Tests {
  static let testData: [TestCase] = [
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

  @Test(arguments: testData.part1)
  func testPart1(_ testCase: TestCase) throws {
    #expect(try Day02(data: testCase.input).part1() == testCase.result1)
  }

  @Test(arguments: testData.part2)
  func testPart2(_ testCase: TestCase) throws {
    #expect(try Day02(data: testCase.input).part2() == testCase.result2)
  }
}
