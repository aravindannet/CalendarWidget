# CalendarWidget - iOS Setup Guide

All Swift source files have been generated. You now need to create the Xcode project structure and configure it. Follow these steps on your Mac.

## Step 1: Create the Xcode Project

1. Open Xcode 15+
2. File > New > Project
3. Choose "iOS" > "App"
4. Configure:
   - **Product Name:** `CalendarWidget`
   - **Bundle ID:** `com.yourname.CalendarWidget` (replace "yourname" with your Apple ID prefix)
   - **Organization Identifier:** `com.yourname`
   - **Team:** Your Personal Team (set up if not already done)
   - **Language:** Swift
   - **User Interface:** SwiftUI
   - **Include Tests:** Uncheck
   - **Minimum Deployment Target:** iOS 17.0

5. Save to: `D:\AntiGravityProjects\CalendarWidget`

## Step 2: Create Folder Structure in Xcode

In Xcode's Project Navigator (left side), manually create the following folder groups (right-click > New Group):

```
CalendarWidget/
├── CalendarWidget/
│   ├── Views/
│   │   └── Components/
│   └── ViewModels/
├── CalendarWidgetExtension/
│   ├── Views/
│   ├── Provider/
│   └── Intents/
└── Shared/
    ├── Models/
    ├── Services/
    ├── Extensions/
    └── DesignSystem/
```

## Step 3: Add Files to Xcode Project

For each `.swift` file in the directory structure from the generated code:

1. In Xcode, right-click the appropriate group
2. Select "Add Files to CalendarWidget..."
3. Navigate to the file on your Mac
4. Check "Copy items if needed"
5. For **Shared/** files: In the file inspector (right panel), check BOTH targets:
   - ✓ CalendarWidget
   - ✓ CalendarWidgetExtension

### Quick reference for which files go in which group:

**CalendarWidget/Views/**
- PermissionView.swift
- SettingsDeniedView.swift
- ContentView.swift
- MonthView.swift
- Components/MonthHeaderView.swift
- Components/EventPillView.swift
- Components/DayCellView.swift

**CalendarWidget/ViewModels/**
- PermissionViewModel.swift
- CalendarViewModel.swift

**CalendarWidget/** (root)
- CalendarWidgetApp.swift

**CalendarWidgetExtension/Intents/**
- ChangeToPreviousMonthIntent.swift
- ChangeToNextMonthIntent.swift

**CalendarWidgetExtension/Provider/**
- CalendarTimelineProvider.swift

**CalendarWidgetExtension/Views/**
- WidgetMonthGridView.swift
- WidgetDayCellView.swift
- WidgetEventPillView.swift

**CalendarWidgetExtension/** (root)
- CalendarWidgetExtension.swift
- CalendarWidgetEntryView.swift

**Shared/Models/**
- CalendarEvent.swift
- CalendarDay.swift
- MonthData.swift

**Shared/Services/**
- SharedDataService.swift
- EventKitService.swift

**Shared/Extensions/**
- Color+Hex.swift
- Date+Calendar.swift

**Shared/DesignSystem/**
- DesignTokens.swift

## Step 4: Add Widget Extension Target

1. In Xcode: File > New > Target
2. Choose "Widget Extension"
3. Configure:
   - **Product Name:** `CalendarWidgetExtension`
   - **Bundle Identifier:** `com.yourname.CalendarWidget.CalendarWidgetExtension`
   - **Include Configuration Intent:** **Uncheck** (we use AppIntents, not SiriKit)
4. Click "Finish"
5. Do NOT create the boilerplate files Xcode generates — we'll replace them with our own

## Step 5: Configure Capabilities and Signing

### Main App Target (CalendarWidget)

1. Select **CalendarWidget** project in navigator
2. Select **CalendarWidget** target
3. Go to **Signing & Capabilities** tab
4. Click **+ Capability**
5. Search and add **App Groups**
6. In the App Groups field, enter: `group.com.yourname.CalendarWidget`
7. Select **Build Settings** tab
8. Search for "Minimum Deployments" and set to **iOS 17.0**
9. Search for "Code Sign Identity" and ensure it's set to your team

### Widget Extension Target (CalendarWidgetExtension)

1. Select **CalendarWidgetExtension** target
2. Go to **Signing & Capabilities**
3. Add **App Groups** with same ID: `group.com.yourname.CalendarWidget`
4. Ensure deployment target is **iOS 17.0**
5. Ensure Code Sign Identity is set

## Step 6: Add EventKit Framework

1. Select **CalendarWidget** target
2. Go to **Build Phases** tab
3. Expand **Link Binary With Libraries**
4. Click **+** and search for "EventKit.framework"
5. Select and add it
6. Do **NOT** add EventKit to the widget extension target (widget has no calendar access)

## Step 7: Configure Info.plist Permissions

1. Right-click `CalendarWidget/Info.plist` in the navigator
2. Open as **Source Code**
3. Add these two keys before the closing `</dict>`:

```xml
<key>NSCalendarsUsageDescription</key>
<string>This app needs access to your calendars to display events in the widget.</string>
<key>NSCalendarsFullAccessUsageDescription</key>
<string>Full access to calendars is required to fetch all event details.</string>
```

4. Save and switch back to **Property List** view

## Step 8: Update Bundle Identifiers

Change all instances of `group.com.yourname.CalendarWidget` to match your actual bundle ID:

- In **Shared/Services/SharedDataService.swift** line 5: 
  ```swift
  private let appGroupID = "group.com.yourname.CalendarWidget"
  ```

- In **CalendarWidget/Views/Components/DayCellView.swift** (if added)
- In **CalendarWidgetExtension/** targets

Replace "yourname" with your actual Apple ID prefix (e.g., "jdoe" if your Apple ID is jdoe@example.com).

## Step 9: Build and Test

1. Select **CalendarWidget** scheme (dropdown at top of Xcode)
2. Select your iPhone as the run destination
3. Press **Cmd+R** to build and run
4. The app should launch on your iPhone
5. Tap "Allow Calendar Access" to grant permission
6. Verify events appear in the calendar grid

## Step 10: Add Widget to Home Screen

1. Long-press your home screen
2. Tap **+** in the top-left corner
3. Search for "Calendar" (the widget name)
4. Select it and choose **Large** size
5. Tap "Add Widget"
6. The widget should appear with your month calendar

## Troubleshooting

### App Groups identifier mismatch
**Error:** Widget shows "Open the app to load events" even after you grant access
**Fix:** Ensure `SharedDataService.swift` line 5 matches both target entitlements

### "CalendarWidgetExtension not found" when building widget
**Fix:** Ensure all files in `CalendarWidgetExtension/` have the widget target selected in the File Inspector (right panel)

### "EKEventStore" not available in widget extension
**Correct behavior.** Widgets cannot use EventKit directly. The main app must call `EventKitService.fetchMonthData()` first.

### Free Apple Developer account: 7-day install
After 7 days, you'll need to re-run from Xcode to renew the certificate. Paid accounts ($99/year) get 1-year certificates.

## Next Steps

Once the app runs on your iPhone:
1. Open the app and grant Full Calendar Access
2. Verify a month of events appears
3. Swipe left/right to navigate months
4. Add the widget to your home screen
5. Tap the prev/next arrows in the widget to navigate months
6. Add Google Calendar in iOS Settings > Calendar > Accounts, and verify events sync

## Design Customization

All colors, fonts, and spacing are defined in `Shared/DesignSystem/DesignTokens.swift`. You can customize:
- `DesignTokens.Colors.background` → widget background color
- `DesignTokens.Colors.accent` → today highlight color (currently coral #FF6155)
- `DesignTokens.Typography` → font sizes and weights
- `DesignTokens.Spacing` → padding and gaps

Timepage-inspired defaults are already applied.
