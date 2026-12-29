# OQAS

OQA line audit app for Android, iOS, web, Windows, macOS and Linux.
It has an animated splash, a login screen, the Audit Status list, the Line
Inspection Details page that opens from its play button, and the Checkpoint
screen where inspectors record results. Light and dark themes;
English, Hindi and Gujarati.

```sh
flutter pub get
flutter run
flutter test
```

## Structure

```
lib/
  app/                App widget, routes, page transition, signed-in shell
  core/
    theme/            Colours, type, spacing, effects, light and dark themes
    responsive/       Breakpoints and context helpers
    widgets/          Component library (import widgets.dart)
    localization/     Language choice, `context.l10n`, failure messages
    media/            Picking photos from files or the camera
    storage/          Settings kept on the device (theme and language)
    constants/        Asset paths and brand names
    error/            Failure and Result types
    utils/            Validators, dates, search and sorting
  features/
    splash/           presentation
    auth/             data, domain, presentation, auth_providers.dart
    audit/            data, domain, presentation, audit_providers.dart
    inspection/       data, domain, presentation, inspection_providers.dart
  l10n/               Translations (`app_<language>.arb`)
```

State and dependency injection use Riverpod; navigation uses go_router.

## Connecting the server

There is no server connection yet. Debug and profile builds accept any
credentials and show sample data; release builds refuse to sign anyone in.

| To connect | Implement         | Return it from                                  |
| ---------- | ----------------- | ----------------------------------------------- |
| Sign-in    | `AuthDataSource`  | `authDataSourceProvider` (`auth_providers.dart`) |
| Audits     | `AuditDataSource` | `auditDataSourceProvider` (`audit_providers.dart`) |
| Checklists and results | `InspectionDataSource` | `inspectionDataSourceProvider` (`inspection_providers.dart`) |

Filtering and sorting run in the app on the full list, and rows are built only
as they scroll into view. If a list grows very large, load it in parts from the
API behind its repository.

## Recording results

Each decision (OK, NG or NA) is sent on its own through `InspectionDataSource`
and the next open checkpoint follows. OK and NG need a score, NG also needs
remarks, NA needs nothing; the rules are in `CheckDraft.missingFor` and the
score range is `inspectionScores`. Sample builds keep results until the app
closes.

## Languages

Texts live in `lib/l10n/app_<language>.arb` and are read with `context.l10n`.
To add a language, copy `app_en.arb`, translate it, and add an entry to
`AppLanguage`. If its script is not covered by the bundled fonts, add a font to
`pubspec.yaml` and to the fallbacks in `app_typography.dart`.

Checklist questions, line names and shifts come from the server and are shown
as received.

The Noto fonts in `assets/fonts` have flattened glyphs, because Flutter drew
the Gujarati letter ઔ blank from the original file.

## Adding a feature

1. Create `lib/features/<name>/` with the layers it needs.
2. Add its path to `app_routes.dart` and its route to the `ShellRoute` in
   `app_router.dart`, then link it from `app_shell.dart`.
3. Build the UI from `core/widgets` and read styles from `context.colors`,
   `context.text` and `context.palette`.
