import Testing

@testable import AdventOfCode

struct Day01Tests {
  let testData = [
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
      result2: -1
    )
  ]

  @Test func testPart1() async throws {
    for testDataEl in testData {
      if testDataEl.result1 == -1 { continue }
      let challenge = Day01(data: testDataEl.input)
      #expect(challenge.part1() == testDataEl.result1)
    }
  }

  @Test func testPart2() async throws {
    for testDataEl in testData {
      if testDataEl.result2 == -1 { continue }
      let challenge = Day01(data: testDataEl.input)
      #expect(try challenge.part2() == testDataEl.result2)
    }
  }
}
