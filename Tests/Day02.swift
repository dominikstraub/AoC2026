import Testing

@testable import AdventOfCode

struct Day02Tests {
  static let testData: [TestCase<Day02>] = [
    (
      input: """
      obbvb
      """,
      result1: 16,
      result2: nil
    ),
    (
      input: """
      roygbv
      """,
      result1: 11,
      result2: nil
    ),
    (
      input: """
      vbgyor
      """,
      result1: 30,
      result2: nil
    ),
    (
      input: """
      vvvvvv
      """,
      result1: 35,
      result2: nil
    ),
    (
      input: """
      rybryb
      """,
      result1: nil,
      result2: 32
    ),
    (
      input: """
      vrvbvg
      """,
      result1: nil,
      result2: 33
    ),
    (
      input: """
      groovyyoyo
      """,
      result1: nil,
      result2: 55
    ),
    (
      input: """
      roygbvroygbvroygbv
      """,
      result1: nil,
      result2: 103
    ),
  ]

  @Test(arguments: testData.part1())
  func testPart1(_ testCase: TestCase<Day02>) throws {
    #expect(try Day02(data: testCase.input).part1() == testCase.result1)
  }

  @Test(arguments: testData.part2())
  func testPart2(_ testCase: TestCase<Day02>) throws {
    #expect(try Day02(data: testCase.input).part2() == testCase.result2)
  }
}
