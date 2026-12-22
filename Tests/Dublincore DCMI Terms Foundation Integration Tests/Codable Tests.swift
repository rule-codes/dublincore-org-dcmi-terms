import Dublincore_DCMI_Terms
import Dublincore_DCMI_Terms_Foundation_Integration
import Foundation
import IETF_RFC_5322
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
