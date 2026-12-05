# AGENTS.md: integrating AttribloomKit

For a coding agent adding affiliate attribution to an iOS app.

- Package: `https://github.com/legitimate-apps/AttribloomKit.git`, product `AttribloomKit`, from `0.3.0`. Install lines are at the top of README.md.
- Step-by-step integration written for agents: https://attribloom.com/agents/ios-affiliate-attribution (Markdown: append `.md`).
- Human guide: https://attribloom.com/guides/ios.
- Rules that matter: resolve a referral only after the app's own consent checks; never block a purchase on the attribution call; if the app uses RevenueCat, send the token as a customer attribute instead of a purchase option (README, "RevenueCat apps").
- Run `swift test` after changes; the tests need no network.
