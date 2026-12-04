# Memory Lane: App Store listing

Copy each field into App Store Connect (My Apps → + → New App, then the App Information and version pages).
Character limits are Apple's, and every field below fits.

## New app form

| Field | Value |
|---|---|
| Platform | iOS |
| Name (30) | **Memory Lane: Daily Outings** (26). "Memory Lane" alone is probably taken. Other options: "Memory Lane: Gentle Recall" (26). |
| Primary language | English (U.S.) |
| Bundle ID | com.lauravlad.memorylane (register it first under Certificates, Identifiers & Profiles → Identifiers) |
| SKU | memorylane-001 |
| User access | Full access |

## App Information

| Field | Value |
|---|---|
| Subtitle (30) | A gentle daily memory game (26) |
| Category | Primary: **Games**, with subcategories **Puzzle** and **Family**. Secondary: **Education**. |
| Content rights | No third-party content. The pictures are original. |
| Age rating | Answer **None** to every question → **4+** |
| Privacy Policy URL | https://lauravlad.github.io/sixfold-games/privacy.html |
| Support URL | https://lauravlad.github.io/sixfold-games/support.html |
| Marketing URL (optional) | https://lauravlad.github.io/sixfold-games/ |
| Copyright | 2026 [your name] |

## Version page

### Promotional text (170)

A new outing every day of the year: a seaside walk, a ride on Chicago’s L, a day at the zoo and more. Large, clear text, no timers, and you can stop and carry on later.

(168 characters. You can change this text any time without a new review.)

### Description (4000)

Memory Lane is a gentle memory game for every day of the year. It was made for older players, and anyone who wants 15 calm minutes for their memory.

EACH DAY IS A SMALL STORY
Every day you go on three outings: one in the morning, one at midday and one in the afternoon. Then in the evening you look back on everything you did. You might:
• help customers at a market stall and remember what each one asked for
• walk along the seaside and spot sea creatures
• ride Chicago’s Red, Blue and Brown Line trains and remember each train’s stops
• stroll through the park, visit the zoo, bake with old recipes or pack for a trip

In the evening you answer questions about the whole day, such as “Who asked for the pears?” or “Which train stopped at Belmont?”

MADE TO BE EASY ON THE EYES
• Large, clear lettering made for low vision
• Strong colours and big buttons
• No timers and no rushing
• A “Read it to me” button reads each list aloud
• It follows your iPhone or iPad text size

GROWS WITH YOU
• Five levels, from Level 1 (2 or 3 things to remember, with pictures) to Level 5 (up to 9 things, words only, in order)
• Each outing gently gets harder or easier to suit you
• From Level 2, a quick sum between remembering and choosing keeps your mind busy

A NEW CHALLENGE EVERY DAY
• A different challenge for every day of the year
• A calendar and a “days in a row” count show your progress
• An optional daily reminder at a time you choose
• Stop at any time and carry on later

SOMETHING RELAXING AFTERWARDS
When you finish the day’s challenge, unwind with Sixfold, a calm tile puzzle where you place numbered tiles so no number repeats in a row, column or box.

EACH OUTING HAS ITS OWN LOOK
Every outing has its own original pictures, inspired by the style of artists such as Joan Miró, Marc Chagall, Wassily Kandinsky, Remedios Varo, Leonora Carrington, Dorothea Tanning and Kay Sage.

PRIVATE AND SIMPLE
No account, no adverts, no in-app purchases and no tracking. Your progress stays on your device, and it works without the internet.

Memory Lane is a friendly daily exercise. It is not a medical test or treatment.

### Keywords (100)

brain,seniors,elderly,older adults,recall,puzzle,daily,mind,large print,words,sudoku,calm,focus

(95 characters. Don't repeat words from the name, and don't add spaces after commas.)

### What's New (version 1.0)

The first version of Memory Lane.

### Screenshots

These are in `ios/AppStore/screenshots/`.
- **iPhone 6.9"** (1320 × 2868): upload the `iphone-*.png` files.
- **iPad 13"** (2064 × 2752): upload the `ipad-*.png` files. They're needed because the app also runs on iPad.

### App Review information

- Sign-in required: **No**
- Notes for the reviewer:

> Memory Lane is a daily memory game for older players. No account is needed. Tap "Start today's challenge" to play: remember a short list, answer a quick sum, then tap the things you remember. Native features: the game files are bundled, so it works fully offline; an optional daily reminder (first screen → "Daily reminder") uses local notifications that skip days already played; gentle haptics confirm taps and results; text size follows the system Dynamic Type setting. No data is collected or sent anywhere.

## App Privacy (the "nutrition label")

App Store Connect → App Privacy → Get Started:
- "Do you or your third-party partners collect data from this app?" → **No, we do not collect data from this app.**
- Result: **Data Not Collected**

Fonts note: when the phone is online, the app loads its lettering from Google Fonts, which sees the phone's IP address like any website would. Apple doesn't count this as collection, because nothing is stored or linked to the person and the app sends no data of its own. To remove the question entirely, the fonts can be bundled inside the app (see the checklist).

## Before you submit: checklist

1. In Xcode, open `ios/MemoryLane.xcodeproj` → target **MemoryLane** → **Signing & Capabilities** → choose your **Team**.
2. Run it on your own iPhone once. Check that the haptics feel right and that a reminder arrives. To test quickly, pick the hour that's coming up next.
3. In App Store Connect, create the app with the fields above. Upload the screenshots and paste in the text.
4. In Xcode: **Product → Archive**. When it finishes: **Distribute App → App Store Connect → Upload**.
5. In App Store Connect, pick the uploaded build on the version page. Answer the export compliance question (no encryption; this is already set in the app). Then **Submit for Review**.
6. Optional but recommended: **TestFlight** first. Invite two or three older friends or relatives, and watch where they hesitate.
7. Optional: bundle the fonts (Atkinson Hyperlegible and Bitter, both free under the SIL Open Font License) so the app never goes online at all.
