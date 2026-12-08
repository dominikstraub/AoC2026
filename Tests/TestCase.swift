@testable import AdventOfCode

typealias TestCase<Day: AdventDay> = (input: String, result1: Day.Answer1?, result2: Day.Answer2?)

/// The examples that have an expected result for that part. Methods, not properties, because the
/// answer types must be generic parameters: `Day` can't be inferred from `Day.Answer1`.
extension Array {
  func part1<Result1, Result2>() -> Self
  where Element == (input: String, result1: Result1?, result2: Result2?) {
    filter { $0.result1 != nil }
  }

  func part2<Result1, Result2>() -> Self
  where Element == (input: String, result1: Result1?, result2: Result2?) {
    filter { $0.result2 != nil }
  }
}
