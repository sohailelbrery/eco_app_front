# Understanding red and green highlights in `main.dart`

When viewing changes (for example in Git diffs or IDE change reviewers), background colors explain how a file changed:

- **Red shading** marks lines that were removed or replaced. In earlier revisions `lib/main.dart` contained the default Flutter counter app; those lines show up with a red background because they were deleted when the file was simplified.
- **Green shading** marks lines that were added. The current `lib/main.dart` now only wires up the `EcoRecycleApp`, so the short entry-point you see highlighted in green indicates the new code that replaced the old sample app.

These colors are only visual cues for the diff view; they do not affect how the app runs.