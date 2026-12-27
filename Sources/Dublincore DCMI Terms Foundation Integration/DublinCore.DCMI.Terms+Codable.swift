public import Dublincore_DCMI_Terms
internal import IETF_RFC_5322
import IETF_RFC_5322_Foundation_Integration
import IETF_RFC_5646

extension DublinCore.DCMI.Terms: Encodable, Decodable {

    enum CodingKeys: String, CodingKey {
        case creator
        case subject
        case publisher
        case contributor
        case date
        case type
        case format
        case identifier
        case source
        case language
        case relation
        case coverage
        case rights
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let text = { (key: CodingKeys) in try container.decodeIfPresent(String.self, forKey: key) }
        let list = { (key: CodingKeys) in try container.decodeIfPresent([String].self, forKey: key) ?? [] }
        let language: IETF.RFC.`5646`.Tag?
        do {
            language = try container.decodeIfPresent(IETF.RFC.`5646`.Tag.self, forKey: .language)
        } catch {
            language = nil
        }
        self.init(
            creator: try list(.creator),
            subject: try list(.subject),
            publisher: try text(.publisher),
            contributor: try list(.contributor),
            date: try container.decodeIfPresent(IETF.RFC.`5322`.DateTime.self, forKey: .date),
            type: try text(.type),
            format: try text(.format),
            identifier: try text(.identifier),
            source: try text(.source),
            language: language,
            relation: try text(.relation),
            coverage: try text(.coverage),
            rights: try text(.rights)
        )
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        let text = { (value: String?, key: CodingKeys) in try container.encodeIfPresent(value, forKey: key) }
        try container.encode(creator, forKey: .creator)
        try container.encode(subject, forKey: .subject)
        try text(publisher, .publisher)
        try container.encode(contributor, forKey: .contributor)
        try container.encodeIfPresent(date, forKey: .date)
        try text(type, .type)
        try text(format, .format)
        try text(identifier, .identifier)
        try text(source, .source)
        try container.encodeIfPresent(language, forKey: .language)
        try text(relation, .relation)
        try text(coverage, .coverage)
        try text(rights, .rights)
    }
}
