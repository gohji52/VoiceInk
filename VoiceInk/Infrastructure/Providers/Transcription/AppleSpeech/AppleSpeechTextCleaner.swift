import Foundation

/// [custom] Apple Speech puts a space before a full-width question mark in Japanese ("ですか ？").
/// Has no app dependencies so it can be unit-tested with plain `swiftc`
/// (see `tests/swift/` in the parent repository).
enum AppleSpeechTextCleaner {
    static func clean(_ text: String) -> String {
        text.replacingOccurrences(of: #"\s+(?=[？！])"#, with: "", options: .regularExpression)
    }
}
