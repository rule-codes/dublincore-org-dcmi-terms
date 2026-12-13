# dublincore-org-dcmi-terms

Use this package when you hold DCMI Metadata Terms, the Dublin Core elements, as Swift values: creators, subjects, a publisher, a date, rights and the rest. Start from `DublinCore.DCMI.Terms`. Dates are `IETF.RFC.`5322`.DateTime` values and a language is an `IETF.RFC.`5646`.Tag`. For Foundation's `Codable`, add `Dublincore DCMI Terms Foundation Integration`.

## Laws

- Every element is optional. The repeatable elements, such as `creator` and `subject`, are lists that are empty when absent.
- With `Dublincore DCMI Terms Foundation Integration`, decoding a missing list gives an empty list.
- With `Dublincore DCMI Terms Foundation Integration`, a language that is not a valid tag decodes as no language.
