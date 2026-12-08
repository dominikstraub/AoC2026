import Testing

@testable import AdventOfCode

struct AdventDayTests {
  @Test func testInitData() {
    let challenge = Day00()
    #expect(challenge.data.starts(with: "4514"))
  }

  private struct Day99: AdventDay {
    var data: String

    func part1() -> Point { Point(x: 1, y: 2) }

    func part2() -> String { "two" }
  }

  @Test func testMixedAnswerTypes() async throws {
    let testData: [TestCase<Day99>] = [
      (input: "", result1: Point(x: 1, y: 2), result2: nil),
      (input: "", result1: nil, result2: "two"),
    ]
    #expect(testData.part1().count == 1)
    #expect(testData.part2().count == 1)
    // The CLI's call path: binding to the extension's default `part2()` would give `.unimplemented`.
    let challenge: any AdventDay = Day99(data: "")
    let outcome = try await AdventOfCode.parse([]).run(part: challenge.part2, named: "Part 2")
    #expect(outcome != .failed && outcome != .unimplemented)
  }
}
