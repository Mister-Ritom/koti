# Store Submission Guide & Metadata Reference

This document contains everything needed to complete the App Store and Google Play Store submission forms.

---

## 1. App Store Connect (Apple)

### General Information
- **App Name:** Koti — Spending Tracker
- **Subtitle:** Private & offline balance log
- **Primary Category:** Finance
- **Secondary Category:** Utilities
- **Bundle ID:** `me.ritom.koti`
- **SKU:** `koti-app`
- **Copyright:** `2026 Ritom`

### URLs Required by Apple
All URLs are derived from your base `AppConstants.appWebsiteLink` (currently set to `https://koti.app`):
- **Privacy Policy URL:** `{appWebsiteLink}/privacy` (e.g. `https://koti.app/privacy`)
- **Support URL:** `{appWebsiteLink}` (or `mailto:me@ritom.in`)
- **Marketing URL (Optional):** `{appWebsiteLink}`

### App Privacy Questionnaire (Nutrition Labels)
When Apple asks **"Do you or your third-party partners collect data from this app?"**:
- **Answer:** **No, we do not collect data from this app.**
- **Tracking:** Select **No** (The app does not track users across apps and websites owned by other companies).

### Age Rating
- Select **4+** (No mature themes, no violence, no gambling, no user-generated open content).

---

## 2. Google Play Console (Android)

### App Details
- **App Name:** Koti
- **Short Description:** Track expenses seamlessly. Beautiful, fast, and completely private.
- **Full Description:** *(See `docs/store_listing.md`)*
- **App Category:** Finance
- **Tags:** Personal Finance, Expense Tracker, Budget

### URLs & Contact
- **Privacy Policy URL:** `{appWebsiteLink}/privacy` (e.g. `https://koti.app/privacy`)
- **Developer Email:** `me@ritom.in`
- **Developer Website:** `{appWebsiteLink}`

### Data Safety Form (Google Play)
Google Play requires filling out the Data Safety questionnaire:
1. **Does your app collect or share any of the required user data types?**  
   ➔ **No** (All data stays offline in the local device SQLite database).
2. **Is all user data collected by your app encrypted in transit?**  
   ➔ **N/A** (No data transmitted over the network).
3. **Do you provide a way for users to request that their data is deleted?**  
   ➔ **Yes** (Users have full control to clear app data, reset accounts, or delete transactions on device).

### App Content / Declarations
- **Financial Features declaration:** Personal financial management / offline expense tracking only. (Does not provide loans, banking services, or credit).
- **Target Audience:** 18 and over (or 13+).
- **Ads:** Select **No, my app does not contain ads**.

---

## 3. Documents Prepared in Your Project
All legal and store metadata files are organized in the `docs/` folder:
- [`docs/privacy_policy.md`](privacy_policy.md) — Full Privacy Policy text (Markdown).
- [`docs/privacy_policy.html`](privacy_policy.html) — Ready-to-host styled HTML page.
- [`docs/terms_of_service.md`](terms_of_service.md) — Terms of Service and EULA.
- [`docs/store_listing.md`](store_listing.md) — Store descriptions and feature highlights.
- [`docs/release_checklist.md`](release_checklist.md) — Step-by-step pre-flight checklist.
