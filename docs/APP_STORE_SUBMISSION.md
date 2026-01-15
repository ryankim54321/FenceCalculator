# App Store Submission Guide

Complete reference for submitting Fence Calculator to the App Store.

---

## App Information

### App Name
```
Fence Calculator - Material Estimator
```
*(30 character limit - using 34, may need to shorten to "Fence Calculator - Estimator")*

### Subtitle
```
Plan Your Fence Project Fast
```
*(30 character limit - using 27)*

### Primary Category
```
Utilities
```

### Secondary Category (Optional)
```
Productivity
```

### Content Rating
```
4+ (No objectionable content)
```

---

## App Store Description

### Short Promotional Text (170 chars)
```
Calculate exactly how many posts, rails, and pickets you need for your fence project. No more guessing or overbuying materials!
```

### Full Description
```
Planning a fence project? Fence Calculator takes the guesswork out of material estimation. Simply enter your fence dimensions and instantly know exactly what you need.

EASY TO USE
• Enter fence length and height
• Adjust post spacing and picket width
• Get instant material counts

ACCURATE CALCULATIONS
• Posts (4×4) - correctly spaced for structural integrity
• Rails (2×4) - 2 rails for standard fences, 3 for tall fences
• Pickets (1×4 or 1×6) - precise count with gap spacing

PRO FEATURES (Optional Upgrade)
• Cost Estimation - Enter your local material prices and get total project cost
• Fence Visualization - See a scaled diagram of your fence layout
• Save Projects - Store multiple fence calculations
• Export & Share - Send material lists to your contractor

PERFECT FOR
• DIY homeowners planning a fence project
• Contractors estimating materials for clients
• Anyone comparing fence options and costs

SAVE MONEY
Stop overbuying materials! Our precise calculations help you purchase exactly what you need, reducing waste and saving money at the lumber yard.

PRIVACY FOCUSED
All your data stays on your device. We don't collect any personal information or track your usage.

Download now and start planning your perfect fence!
```

---

## Keywords (100 characters)

```
fence,calculator,materials,lumber,posts,rails,pickets,cost,estimate,diy,contractor,wood,privacy
```
*(99 characters)*

### Alternative Keywords to Test
```
fence,calculator,materials,estimate,lumber,posts,pickets,cost,diy,backyard,wood,home,building
```

---

## URLs

### Privacy Policy URL
```
https://github.com/[USERNAME]/FenceCalculator/blob/main/docs/privacy-policy.md
```
*Or use GitHub Pages:*
```
https://[USERNAME].github.io/FenceCalculator/privacy-policy
```

### Terms of Use URL (App Store Connect calls this "License Agreement URL")
```
https://github.com/[USERNAME]/FenceCalculator/blob/main/docs/terms-of-use.md
```

### Support URL
```
https://github.com/[USERNAME]/FenceCalculator/issues
```

### Marketing URL (Optional)
```
https://github.com/[USERNAME]/FenceCalculator
```

---

## In-App Purchases

### 1. Monthly Subscription

| Field | Value |
|-------|-------|
| Reference Name | Monthly Pro |
| Product ID | `com.ryankim.fencecalculator.pro.monthly` |
| Type | Auto-Renewable Subscription |
| Price | $1.99 USD |
| Subscription Group | Pro Access |
| Duration | 1 Month |

**Display Name:**
```
Monthly Pro
```

**Description:**
```
Unlock cost estimation, fence visualization, project saving, and export features. Cancel anytime.
```

### 2. Lifetime Access

| Field | Value |
|-------|-------|
| Reference Name | Lifetime Pro |
| Product ID | `com.ryankim.fencecalculator.pro.lifetime` |
| Type | Non-Consumable |
| Price | $4.99 USD |

**Display Name:**
```
Lifetime Pro
```

**Description:**
```
One-time purchase. Unlock all Pro features forever including cost estimation, fence visualization, project saving, and export.
```

---

## Screenshots

Screenshots are located at: `/FenceCalculator/Screenshots/`

### iPhone 6.9" (Required - iPhone 16 Pro Max)
- `screenshot_1.png` - "Know Exactly What You Need"
- `screenshot_2.png` - "Just Slide to Set Your Fence"
- `screenshot_3.png` - "Never Overbuy Materials Again"
- `screenshot_4.png` - "Beautiful Day & Night"

### Additional Sizes Needed
You may want to generate additional sizes:
- iPhone 6.7" (iPhone 15 Plus)
- iPhone 6.5" (iPhone 11 Pro Max)
- iPhone 5.5" (iPhone 8 Plus)
- iPad Pro 12.9" (if supporting iPad)

---

## App Review Information

### Contact Information
```
First Name: Ryan
Last Name: Kim
Phone: [Your phone number]
Email: [Your email]
```

### Demo Account
```
Not required - no login needed
```

### Notes for Review
```
Fence Calculator is a simple utility app for estimating fence materials.

To test Pro features:
1. Launch the app
2. Enter fence dimensions
3. Tap "Unlock Cost Estimates" button
4. The paywall will appear with Monthly ($1.99) and Lifetime ($4.99) options

The app uses StoreKit 2 for in-app purchases. All calculations are performed locally and no user data is collected.
```

---

## Version Information

### Version Number
```
1.0
```

### Build Number
```
1
```

### What's New (Release Notes)
```
Initial release of Fence Calculator!

• Calculate posts, rails, and pickets for any fence size
• Adjustable post spacing and picket gap
• Pro: Cost estimation with custom material prices
• Pro: Visual fence diagram
• Beautiful design with dark mode support
```

---

## Age Rating Questionnaire

| Question | Answer |
|----------|--------|
| Cartoon or Fantasy Violence | None |
| Realistic Violence | None |
| Sexual Content or Nudity | None |
| Profanity or Crude Humor | None |
| Alcohol, Tobacco, or Drug Use | None |
| Simulated Gambling | None |
| Horror/Fear Themes | None |
| Medical/Treatment Information | None |
| Unrestricted Web Access | No |

**Result:** Rated 4+

---

## Checklist Before Submission

### Code & Build
- [ ] App builds without errors
- [ ] Tested on real device
- [ ] Tested on multiple screen sizes
- [ ] All features working correctly
- [ ] StoreKit purchases tested in sandbox

### App Store Connect
- [ ] App created in App Store Connect
- [ ] Bundle ID matches: `com.ryankim.FenceCalculator`
- [ ] App icon uploaded (1024x1024)
- [ ] Screenshots uploaded for all required sizes
- [ ] Description and metadata filled in
- [ ] Privacy Policy URL added
- [ ] Support URL added
- [ ] In-App Purchases created and submitted for review
- [ ] Pricing set to Free

### Legal
- [ ] Privacy Policy hosted and accessible
- [ ] Terms of Use hosted and accessible
- [ ] Age rating questionnaire completed

### Final Steps
- [ ] Archive build from Xcode
- [ ] Upload to App Store Connect
- [ ] Select build for review
- [ ] Submit for review

---

## Post-Submission

### Expected Review Time
- Typically 24-48 hours
- Can take up to 7 days for first submission

### Common Rejection Reasons to Avoid
1. **Crashes** - Test thoroughly before submission
2. **Broken links** - Verify Privacy Policy and Support URLs work
3. **Incomplete metadata** - Fill in all required fields
4. **IAP issues** - Make sure products are submitted for review too

### After Approval
1. Set release date (manual or automatic)
2. Monitor ratings and reviews
3. Respond to user feedback
4. Plan updates based on feedback

---

## Quick Reference

| Item | Value |
|------|-------|
| Bundle ID | `com.ryankim.FenceCalculator` |
| Team ID | `S254H9MA9X` |
| Monthly IAP ID | `com.ryankim.fencecalculator.pro.monthly` |
| Lifetime IAP ID | `com.ryankim.fencecalculator.pro.lifetime` |
| iOS Target | 17.0+ |
| Category | Utilities |
| Price | Free (with IAP) |
