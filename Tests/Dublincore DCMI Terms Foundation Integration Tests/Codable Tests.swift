import Dublincore_DCMI_Terms
import Dublincore_DCMI_Terms_Foundation_Integration
import Foundation
import IETF_RFC_5322
import IETF_RFC_5646
import Testing

enum `Codable Tests` {}

extension `Codable Tests` {
    @Suite
    struct `Dublin Core through Foundation Codable` {
        @Test
        func `Dublin Core metadata survives a JSON round trip`() throws {
            let metadata = DublinCore.DCMI.Terms(
                creator: ["Alice", "Bob"],
                subject: ["Swift"],
                publisher: "Example Press",
                date: try IETF.RFC.`5322`.DateTime(year: 2025, month: 1, day: 1),
                rights: "© 2025"
            )

            let decoded = try JSONDecoder().decode(
                DublinCore.DCMI.Terms.self,
                from: try JSONEncoder().encode(metadata)
            )

            #expect(decoded == metadata)
        }

        @Test
        func `Every term is written under its own name and read back`() throws {
            let metadata = DublinCore.DCMI.Terms(
                creator: ["Alice"],
                subject: ["Swift"],
                publisher: "Example Press",
                contributor: ["Bob"],
                date: try IETF.RFC.`5322`.DateTime(year: 2025, month: 1, day: 1),
                type: "Text",
                format: "PDF",
                identifier: "ISBN 0",
                source: "Notes",
                language: try IETF.RFC.`5646`.Tag("en-US"),
                relation: "Volume 2",
                coverage: "Utrecht",
                rights: "CC0"
            )
            let encoder = JSONEncoder()
            encoder.outputFormatting = .sortedKeys
            let data = try encoder.encode(metadata)

            #expect(
                String(decoding: data, as: UTF8.self)
                    == #"{"contributor":["Bob"],"coverage":"Utrecht","creator":["Alice"],"#
                    + #""date":"Wed, 01 Jan 2025 00:00:00 +0000","format":"PDF","identifier":"ISBN 0","#
                    + #""language":"en-US","publisher":"Example Press","relation":"Volume 2","rights":"CC0","#
                    + #""source":"Notes","subject":["Swift"],"type":"Text"}"#
            )
            #expect(try JSONDecoder().decode(DublinCore.DCMI.Terms.self, from: data) == metadata)
        }

        @Test
        func `Absent terms are left out, and empty lists are written`() throws {
            let encoder = JSONEncoder()
            encoder.outputFormatting = .sortedKeys
            let data = try encoder.encode(DublinCore.DCMI.Terms())
            #expect(String(decoding: data, as: UTF8.self) == #"{"contributor":[],"creator":[],"subject":[]}"#)
        }

        @Test
        func `A language that is not a valid tag decodes as no language`() throws {
            let json = Data(#"{"creator":[],"subject":[],"contributor":[],"language":"not a tag!"}"#.utf8)
            let decoded = try JSONDecoder().decode(DublinCore.DCMI.Terms.self, from: json)
            #expect(decoded.language == nil)
        }

        @Test
        func `Absent creators, subjects and contributors decode as empty`() throws {
            let decoded = try JSONDecoder().decode(DublinCore.DCMI.Terms.self, from: Data("{}".utf8))
            #expect(decoded.creator.isEmpty)
            #expect(decoded.subject.isEmpty)
            #expect(decoded.contributor.isEmpty)
        }
    }
}
