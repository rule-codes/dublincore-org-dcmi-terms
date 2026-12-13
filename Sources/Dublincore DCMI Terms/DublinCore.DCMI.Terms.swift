public import IETF_RFC_5322
public import IETF_RFC_5646

extension DublinCore.DCMI {

    public struct Terms: Hashable, Sendable {

        public let creator: [String]

        public let subject: [String]

        public let publisher: String?

        public let contributor: [String]

        public let date: IETF.RFC.`5322`.DateTime?

        public let type: String?

        public let format: String?

        public let identifier: String?

        public let source: String?

        public let language: IETF.RFC.`5646`.Tag?

        public let relation: String?

        public let coverage: String?

        public let rights: String?

        public init(
            creator: [String] = [],
            subject: [String] = [],
            publisher: String? = nil,
            contributor: [String] = [],
            date: IETF.RFC.`5322`.DateTime? = nil,
            type: String? = nil,
            format: String? = nil,
            identifier: String? = nil,
            source: String? = nil,
            language: IETF.RFC.`5646`.Tag? = nil,
            relation: String? = nil,
            coverage: String? = nil,
            rights: String? = nil
        ) {
            self.creator = creator
            self.subject = subject
            self.publisher = publisher
            self.contributor = contributor
            self.date = date
            self.type = type
            self.format = format
            self.identifier = identifier
            self.source = source
            self.language = language
            self.relation = relation
            self.coverage = coverage
            self.rights = rights
        }
    }
}
