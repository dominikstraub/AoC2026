import Testing

@testable import AdventOfCode

struct Day04Tests {
  static let testData: [TestCase<Day04>] = [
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
      result2: nil
    ),
    (
      input: """
      rgbrgbrgbr
      """,
      result1: 3,
      result2: nil
    ),
    (
      input: """
      ?rv
      """,
      result1: 2,
      result2: nil
    ),
    (
      input: """
      o??v???y
      """,
      result1: 5,
      result2: nil
    ),
    (
      input: """
      ??bg?v??
      """,
      result1: 4,
      result2: nil
    ),
    (
      input: """
      ??b?????
      """,
      result1: 1,
      result2: nil
    ),
    (
      input: """
      ???
      """,
      result1: 1,
      result2: nil
    ),
    (
      input: """
      rro??
      ?g
      ?g???
      ??r?????
      ??g?
      ??
      yy?v?o
      ???v
      b?g??
      ?y??v?or
      ????r?o
      ??
      ?????
      ?r??v?r
      """,
      result1: nil,
      result2: 16
    ),
    (
      input: """
      rro???g?g?????r???????g???yy?v?o???vb?g???y??v?or????r?o????????r??v?r
      """,
      result1: nil,
      result2: 16
    ),
  ]

  @Test(arguments: testData.part1())
  func testPart1(_ testCase: TestCase<Day04>) {
    #expect(Day04(data: testCase.input).part1() == testCase.result1)
  }

  @Test(arguments: testData.part2())
  func testPart2(_ testCase: TestCase<Day04>) {
    #expect(Day04(data: testCase.input).part2() == testCase.result2)
  }
}
