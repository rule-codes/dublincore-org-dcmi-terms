#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Dublin_Core_DCMI_Terms
    import Dublin_Core_DCMI_Terms_Foundation_Integration
    import Foundation
    import Testing

    extension Allocations {

        @Test
        func `DublinCore DCMI Terms encode to a JSON encoder`() {
            let metadata = DublinCore.DCMI.Terms(creator: ["Alice"], publisher: "Example Press")
            let encoder = JSONEncoder()
            Self.record("DublinCore.DCMI.Terms.encode(to:)", expected: 15) {
                do { Benchmark.consume(try encoder.encode(metadata)) } catch {}
            }
        }

        @Test
        func `DublinCore DCMI Terms init from a JSON decoder`() throws {
            let data = try JSONEncoder().encode(DublinCore.DCMI.Terms(creator: ["Alice"], publisher: "Example Press"))
            let decoder = JSONDecoder()
            Self.record("DublinCore.DCMI.Terms.init(from:)", expected: 22) {
                do { Benchmark.consume(try decoder.decode(DublinCore.DCMI.Terms.self, from: data)) } catch {}
            }
        }
    }
#endif
