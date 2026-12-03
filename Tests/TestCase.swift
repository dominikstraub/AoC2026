typealias TestCase = (input: String, result1: Int, result2: Int)

/// The examples that have an expected result for that part; `-1` means none.
extension [TestCase] {
  var part1: Self { filter { $0.result1 != -1 } }
  var part2: Self { filter { $0.result2 != -1 } }
}
