import Testing

@testable import AdventOfCode

struct Day06Tests {
  static let testData: [TestCase] = [
    (
      input: """
      7-8
      6-9,8
      1-4,6
      5-7,6,2
      9-2,4
      3-1
      8-3
      """,
      result1: 6,
      result2: 1222  // (12,22)
    )
  ]

  @Test(arguments: testData.part1)
  func testPart1(_ testCase: TestCase) throws {
    #expect(try Day06(data: testCase.input).part1() == testCase.result1)
  }

  @Test(arguments: testData.part2)
  func testPart2(_ testCase: TestCase) throws {
    #expect(try Day06(data: testCase.input).part2() == testCase.result2)
  }
}
