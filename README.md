# Richie Editions SDK for iOS Demo

This is an iOS app demonstrating the usage of the Richie Editions SDK framework.

The app initializes the SDK at launch, once initialization is done, it updates the feed content and displays the available editions.

## How to use

Use tap to download an edition, cancel an ongoing download or open a downloaded edition. Use a long tap to delete a downloaded edition. 

## Reader appearance

`AppCoordinator.makeReaderAppearance()` shows how to change the look of the reader with `Editions.readerAppearance`:

- `gridSectionLayout` selects how the page overview shows the sections of an issue: `.labeled` (the default), `.grouped` or `.none`.
- `showsContentsSectionHeaders` shows or hides the section names in the contents list.
- `gridSectionHeaderStyle`, `contentsSectionHeaderStyle` and `contentsItemTitleStyle` set the font, color, kerning, line height and letter case of those texts.

Each property has a default, so an app sets only what it changes.

## Background downloads

`Editions.backgroundEditionsDownloader` downloads editions in a background URL session. The transfer continues while the app is suspended or terminated. The example has the wiring that an app needs for it:

- `AppDelegate` calls `Richie.shared.handleEventsForBackgroundURLSession(identifier:completionHandler:)` from `application(_:handleEventsForBackgroundURLSession:completionHandler:)`.
- The app creates `Editions` in each launch, also when the system launches it in the background. `AppCoordinator` does this.

The example does not start a background download. An app starts one with `backgroundEditionsDownloader.downloadEdition(_:)`.

## Building

Open `EditionsSample.xcodeproj` and build.

The repository uses [XcodeGen] to create the project file, and the SDK is integrated using [SPM] `Swift Package Manager`. Use the included script `generate-xcode-project.sh` to regenerate the project file after editing `project.yml` if you want to modify the project.

[XcodeGen]: https://github.com/yonaskolb/XcodeGen
[SPM]: https://www.swift.org/package-manager/
