# dublincore-org-dcmi-terms

An independent implementation of Dublincore DCMI Terms. Not affiliated with, endorsed by or certified by the Dublin Core Metadata Initiative.

Use this package when you hold DCMI Metadata Terms, the Dublin Core elements, as Swift values: creators, subjects, a publisher, a date, rights and the rest.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/dublincore-org-dcmi-terms", branch: "main")`
- `.product(name: "Dublincore DCMI Terms", package: "dublincore-org-dcmi-terms")`
- `.product(name: "Dublincore DCMI Terms Foundation Integration", package: "dublincore-org-dcmi-terms")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Dublincore DCMI Terms` (library)
- `Dublincore DCMI Terms Foundation Integration` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Dublincore_DCMI_Terms

- `DublinCore` (enum)
- `DublinCore.DCMI` (enum)
- `DublinCore.DCMI.Terms` (struct)
