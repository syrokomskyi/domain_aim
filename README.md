[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/domain_aim/master/images/warpgogol-mark.png) open engineering

Appraise top-level domains for a purpose: graded suitability tables answer whether a TLD fits a use case such as a personal business card site.


API fingerprint:

```dart
final appraiser = Appraiser.personalBusinessCard();
final grade = appraiser.appraiseTld('com');
final fittingEndings = appraiser.fit;
```

[![Pub version](https://img.shields.io/pub/v/domain_aim.svg)](https://pub.dev/packages/domain_aim)
[![CI](https://github.com/syrokomskyi/domain_aim/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/domain_aim/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/domain_aim)](https://pub.dev/packages/domain_aim/score)

[pub.dev](https://pub.dev/packages/domain_aim) | [API reference](https://pub.dev/documentation/domain_aim/latest/) | [Repository](https://github.com/syrokomskyi/domain_aim) | [License](https://github.com/syrokomskyi/domain_aim/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add the Dart package `domain_aim` to this project.

Inspect the installed package version and public API. Use `package:domain_aim/domain_aim.dart` and the package's appraiser API instead of handwritten domain suitability logic while preserving existing behavior. Handle relevant failures and resource ownership. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Rank candidate domains for a project:**

```text
Appraise a list of candidate domain names for a personal business card site with `domain_aim` in a Dart application.

Grade each domain's ending with `Appraiser.personalBusinessCard()` and print the candidates ordered by grade.

Inspect the installed package version and public API before changing code. Preserve existing behavior, handle relevant failures and resource ownership, and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
```

### Deterministic setup

Install the package:

```sh
dart pub add domain_aim
```

Import it:

```dart
import 'package:domain_aim/domain_aim.dart';
```

Appraise a TLD for use as a personal business card site:

```dart
final appraiser = Appraiser.personalBusinessCard();
print(appraiser.appraiseTld('com'));
```

```text
YES
```

## Capability map

| Member | Kind | Description |
| --- | --- | --- |
| `Appraiser` | class | Grades TLDs and domains against one suitability table. Construct directly with custom data or through a named factory such as `Appraiser.personalBusinessCard()`. |
| `Appraiser.appraiseTld` | method | Returns the `Grade` of one TLD or ending, or `null` when the ending is not in the table. |
| `Appraiser.appraiseDomain` | method | Grades a full domain by matching its longest known ending, including second-level endings such as `com.au`. |
| `Appraiser.filter` | method | Returns the endings carrying any of the given grades, grouped by grade and sorted. |
| `Appraiser.fit` | getter | Endings graded `YES`, `Yes`, or `yes`. |
| `Appraiser.unfit` | getter | Endings graded `NO`, `No`, or `no`. |
| `Appraiser.rated` / `unrated` | getters | Endings with or without an explicit grade. |
| `Grade` | enum | Seven ordered grades: `YES` > `Yes` > `yes` > `unrated` position aside, `NO` > `No` > `no` descending. |
| `Suitability` | enum | The documented use cases; `personalBusinessCard` is the table shipped with the package. |
| `endingsGrade` | constant map | The bundled per-ending grades for the personal-business-card suitability. |

## Usage

The examples assume the import:

```dart
import 'package:domain_aim/domain_aim.dart';
```

### Grade one ending

```dart
final appraiser = Appraiser.personalBusinessCard();
print(appraiser.appraiseTld('com'));
```

```text
YES
```

### List the suitable endings

```dart
final appraiser = Appraiser.personalBusinessCard();
final yesEndings = appraiser.filter([Grade.YES, Grade.Yes, Grade.yes]);
print(yesEndings.keys.take(5).toList());
```

```text
[biz, black, com, contact, cool]
```

Grade relevance is `YES` > `Yes` > `yes`; the same casing scale applies to the negative grades.

### Grade a full domain

```dart
print(appraiser.appraiseDomain('myname.com.au'));
```

```text
yes
```

The longest matching ending wins, so a second-level ending such as `com.au` is graded before `au`.

### Custom suitability tables

Construct `Appraiser` directly with your own `EndingsGrade` map to appraise domains for a use case the package does not ship. The bundled table originates from the maintainer's [grading spreadsheet](https://docs.google.com/spreadsheets/d/19pdLp-b3vX9dGn3TsSvFMT5G0sdyfOhI6_Bmcdxju-I).

Use the capability map for the complete API surface. Generated API documentation gives member-level signatures.

## Contracts and limitations

The package is pure Dart, offline, and runs wherever the Dart SDK runs.

Grades are a static curated snapshot of registry positioning and reputation; they are opinions encoded as data, not measurements, and they drift as the TLD landscape evolves. Endings missing from the table appraise to `null` rather than to a negative grade. Lookup is case-insensitive because DNS names are case-insensitive; a fully qualified domain with one trailing root dot is accepted.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

The workflow does not measure coverage, test the lower Dart SDK bound, or run matrix builds across operating systems.

See [Dart CI](https://github.com/syrokomskyi/domain_aim/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/domain_aim/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/domain_aim/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/domain_aim/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/domain_aim/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/domain_aim/master/images/warpgogol-mark.png) open engineering
