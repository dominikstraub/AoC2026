import Testing

@testable import AdventOfCode

struct Day01Tests {
  static let testData: [TestCase<Day01>] = [
    (
      input: """
      57
      57
      55
      57
      76
      78
      57
      45
      43
      78
      43
      76
      43
      78
      57
      45
      57
      76
      43
      43
      76
      """,
      result1: 186276,
      result2: 193050
    )
  ]

  @Test(arguments: testData.part1())
  func testPart1(_ testCase: TestCase<Day01>) {
    #expect(Day01(data: testCase.input).part1() == testCase.result1)
  }

  @Test(arguments: testData.part2())
  func testPart2(_ testCase: TestCase<Day01>) {
    #expect(Day01(data: testCase.input).part2() == testCase.result2)
  }
}
