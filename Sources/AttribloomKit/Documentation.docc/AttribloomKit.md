# ``AttribloomKit``

Attribute App Store purchases and subscriptions to the affiliate who referred them, using a StoreKit 2 `appAccountToken`.

## Overview

AttribloomKit binds a referral (an Attribloom click handoff or a referral code) to an `appAccountToken` issued by Attribloom, stores it for the signed-in app account, and supplies it to StoreKit 2 purchases. Apple's signed App Store Server Notifications v2 then carry the token back to Attribloom, which credits the affiliate and reverses the commission on a refund. The package has no third-party dependencies and uses no IDFA or fingerprinting.

The full integration guide, including RevenueCat apps and sandbox testing, is at [attribloom.com/guides/ios](https://attribloom.com/guides/ios).

## Topics

### Binding a referral

- ``Attribloom``
- ``ClickHandoff``
