import Testing

@testable import AdventOfCode

struct Day07Tests {
  static let testData: [TestCase<Day07>] = [
    (
      input: """
      A is at 10606,13707
      B is +17,-161 from A
      C is -91,+60 from D
      E is at 10379,13888
      G is +0,-0 from H
      SHOVEL is between F and C
      F is at 9960,13817
      D is between E and B
      """,
      result1: 1_018_513_797,
      result2: nil
    )
  ]

  @Test(arguments: testData.part1())
  func testPart1(_ testCase: TestCase<Day07>) throws {
    #expect(try Day07(data: testCase.input).part1() == testCase.result1)
  }

  @Test(arguments: testData.part2())
  func testPart2(_ testCase: TestCase<Day07>) throws {
    #expect(try Day07(data: testCase.input).part2() == testCase.result2)
  }
}
