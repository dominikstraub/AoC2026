import Testing

@testable import AdventOfCode

struct Day00Tests {
  static let testData: [TestCase<Day00>] = [
    (
      input: """
      1,2
      3,4
      5,6

      """,
      result1: nil,
      result2: nil
    )
  ]

  @Test(arguments: testData.part1())
  func testPart1(_ testCase: TestCase<Day00>) throws {
    #expect(try Day00(data: testCase.input).part1() == testCase.result1)
  }

  @Test(arguments: testData.part2())
  func testPart2(_ testCase: TestCase<Day00>) throws {
    #expect(try Day00(data: testCase.input).part2() == testCase.result2)
  }
}
