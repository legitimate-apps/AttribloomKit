import Foundation

#if os(iOS)
import UIKit
#endif

/// Referral values copied by Attribloom's App Store handoff.
public enum ClickHandoff {
    /// Extracts the signed token from a bare token or a canonical Attribloom handoff URL.
    /// Attribloom verifies the signature when binding.
    public static func parse(_ value: String) -> String? {
        let pasted = value.trimmingCharacters(in: .whitespacesAndNewlines)
        let prefix = ["https://attribloom.com/c/", "https://api.attribloom.com/c/"]
            .first(where: { pasted.hasPrefix($0) })
        let token: String
        if let prefix {
            guard !pasted.contains(where: \.isNewline) else { return nil }
            let path = pasted.dropFirst(prefix.count).prefix(while: { $0 != "?" && $0 != "#" })
            token = String(path.hasSuffix("/") ? path.dropLast() : path)
        } else {
            token = pasted
        }
        return token.range(of: #"\A[A-Za-z0-9_.-]+\.[A-Za-z0-9_-]+\z"#, options: .regularExpression)
            == nil ? nil : token
    }

#if os(iOS)
    /// Detects URL-shaped content without prompting before attempting a single paste per install.
    /// Pass `allowLegacyPaste: true` only from a user's explicit paste action; it reads even after the automatic attempt.
    @MainActor
    public static func readClipboardOnce(allowLegacyPaste: Bool = false) async -> String? {
        let defaults = UserDefaults.standard
        let key = "com.attribloom.didReadClickHandoff"
        let pasteboard = UIPasteboard.general
        if !allowLegacyPaste {
            // Automatic path: once per install, and only when a URL is present (no prompt to check).
            guard !defaults.bool(forKey: key) else { return nil }
            let patterns = try? await pasteboard.detectedPatterns(for: [\.probableWebURL])
            guard patterns?.contains(\.probableWebURL) == true else { return nil }
            guard !defaults.bool(forKey: key) else { return nil }
        }
        guard pasteboard.hasStrings else { return nil }
        // Mark the attempt before reading, including when the user denies the paste.
        defaults.set(true, forKey: key)
        return pasteboard.string.flatMap(parse)
    }
#endif
}
