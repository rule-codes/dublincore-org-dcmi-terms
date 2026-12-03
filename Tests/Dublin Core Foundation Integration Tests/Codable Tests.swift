import Dublin_Core
import Dublin_Core_Foundation_Integration
import Foundation
import RFC_5322
import Testing

enum `Codable Tests` {}

extension `Codable Tests` {
    @Suite
    struct `Dublin Core through Foundation Codable` {
        @Test
        func `Dublin Core metadata survives a JSON round trip`() throws {
            let metadata = DublinCore.Metadata(
                creator: ["Alice", "Bob"],
                subject: ["Swift"],
                publisher: "Example Press",
                date: try IETF.RFC.`5322`.Date(year: 2025, month: 1, day: 1),
                rights: "© 2025"
            )

            let decoded = try JSONDecoder().decode(
                DublinCore.Metadata.self,
                from: try JSONEncoder().encode(metadata)
            )

            #expect(decoded == metadata)
        }
    }
}
