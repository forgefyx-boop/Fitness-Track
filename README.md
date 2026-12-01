# Fitness Track

A native SwiftUI workout tracker for iPhone.

## Features
- Weekly exercise plan with short form tips
- Workout entries for weight (kg), sets, reps, form, and notes
- Workout history with delete support
- Logs saved as a JSON file in the app's Documents folder, separate from Safari data

## Build an unsigned IPA
1. Open the **Actions** tab.
2. Run **Build iOS IPA** (or push a commit to main).
3. Open the completed workflow run.
4. Download the **FitnessTrack-unsigned-IPA** artifact.
5. Sign the IPA with Sideloadly.

The included exercise plan is starter content. Replace it with the exact exercises and media from your website when those source files are added to this repository.

## Data
Workout logs stay on the iPhone in the app's Documents folder. Deleting the app may delete its local data, so export/backup support should be added before relying on it as your only record.
