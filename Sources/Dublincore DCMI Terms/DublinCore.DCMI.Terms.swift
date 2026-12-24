public import IETF_RFC_5322
public import IETF_RFC_5646
import Product_Macro

extension DublinCore.DCMI {

    @Memberwise
    public struct Terms: Hashable, Sendable {

        @Default([])
        public let creator: [String]

        @Default([])
        public let subject: [String]

        @Default(nil)
        public let publisher: String?

        @Default([])
        public let contributor: [String]

        @Default(nil)
        public let date: IETF.RFC.`5322`.DateTime?

        @Default(nil)
        public let type: String?

        @Default(nil)
        public let format: String?

        @Default(nil)
        public let identifier: String?

        @Default(nil)
        public let source: String?

        @Default(nil)
        public let language: IETF.RFC.`5646`.Tag?

        @Default(nil)
        public let relation: String?

        @Default(nil)
        public let coverage: String?

        @Default(nil)
        public let rights: String?
    }
}
