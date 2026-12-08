import Testing

@testable import AdventOfCode

struct Day05Tests {
  static let testData: [TestCase<Day05>] = [
    (
      input: """
      [9] [*9] [/2] [1->9] [oct] [bksp]
      """,
      result1: 4268,
      result2: 35_332_647
    )
  ]

  @Test(arguments: testData.part1())
  func testPart1(_ testCase: TestCase<Day05>) throws {
    #expect(Day05(data: testCase.input).part1() == testCase.result1)
  }

  @Test(arguments: testData.part2())
  func testPart2(_ testCase: TestCase<Day05>) throws {
    #expect(Day05(data: testCase.input).part2() == testCase.result2)
  }
}
