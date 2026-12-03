import Testing

@testable import AdventOfCode

struct AdventDayTests {
  @Test func testInitData() {
    let challenge = Day00()
    #expect(challenge.data.starts(with: "4514"))
  }
}
