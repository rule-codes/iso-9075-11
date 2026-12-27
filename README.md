# iso-9075-11

Use this package when you need the information schema of a SQL database as ISO/IEC 9075-11 (SQL/Schemata) defines it.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/iso-9075-11", branch: "main")`
- `.product(name: "ISO 9075-11", package: "iso-9075-11")`
- `.product(name: "ISO 9075-11 Test Support", package: "iso-9075-11")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `ISO 9075-11` (library)
- `ISO 9075-11 Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### ISO_9075_11

- `ISO.9075.11` (enum)
- `ISO.9075.11.Schema` (struct)
- `ISO.9075.11.Schema.Column` (struct)
- `ISO.9075.11.Schema.Table` (struct)
