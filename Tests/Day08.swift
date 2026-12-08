import Testing

@testable import AdventOfCode

struct Day08Tests {
  static let testData: [TestCase<Day08>] = [
    (
      input: """
      Seed: abcde
      Password start: 60
      Password length: 8
      """,
      result1: "dceacbed",
      result2: "edebcaac"
    )
  ]

  @Test(arguments: testData.part1())
  func testPart1(_ testCase: TestCase<Day08>) throws {
    #expect(try Day08(data: testCase.input).part1() == testCase.result1)
  }

  @Test(arguments: testData.part2())
  func testPart2(_ testCase: TestCase<Day08>) throws {
    #expect(try Day08(data: testCase.input).part2() == testCase.result2)
  }
}
