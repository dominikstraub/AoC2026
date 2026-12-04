import Testing

@testable import AdventOfCode

struct Day04Tests {
  static let testData: [TestCase] = [
    (
      input: """
      rgbrgbrgbr
      ?rv
      o??v???y
      ??bg?v??
      ??b?????
      ???
      """,
      result1: 16,
      result2: -1
    ),
    (
      input: """
      rgbrgbrgbr
      """,
      result1: 3,
      result2: -1
    ),
    (
      input: """
      ?rv
      """,
      result1: 2,
      result2: -1
    ),
    (
      input: """
      o??v???y
      """,
      result1: 5,
      result2: -1
    ),
    (
      input: """
      ??bg?v??
      """,
      result1: 4,
      result2: -1
    ),
    (
      input: """
      ??b?????
      """,
      result1: 1,
      result2: -1
    ),
    (
      input: """
      ???
      """,
      result1: 1,
      result2: -1
    ),
  ]

  @Test(arguments: testData.part1)
  func testPart1(_ testCase: TestCase) throws {
    #expect(try Day04(data: testCase.input).part1() == testCase.result1)
  }

  @Test(arguments: testData.part2)
  func testPart2(_ testCase: TestCase) throws {
    #expect(try Day04(data: testCase.input).part2() == testCase.result2)
  }
}
