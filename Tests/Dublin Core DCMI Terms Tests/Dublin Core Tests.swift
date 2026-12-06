import Dublin_Core_DCMI_Terms
import IETF_RFC_5322
import Testing

enum `Dublin Core Tests` {}

extension `Dublin Core Tests` {
    @Suite
    struct `Dublin Core metadata` {
        @Test
        func `Dublin Core metadata records creators, subjects and a publisher`() throws {
            let metadata = DublinCore.DCMI.Terms(
                creator: ["Alice", "Bob"],
                subject: ["Swift", "Programming"],
                publisher: "Example Press",
                date: try IETF.RFC.`5322`.DateTime(year: 2025, month: 1, day: 1),
                rights: "© 2025"
            )

            #expect(metadata.creator.count == 2)
            #expect(metadata.subject.contains("Swift"))
            #expect(metadata.publisher == "Example Press")
        }
    }
}
