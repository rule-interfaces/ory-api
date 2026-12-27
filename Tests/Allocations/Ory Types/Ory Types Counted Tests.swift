#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Form
    import JSON
    import Ory_Types
    import Testing

    extension Allocations {
        @Test
        func `Shape of a value that can be removed`() {
            let fields = Ory.Change<Swift.String>.fields
            Self.record("Ory.Change.Fields.shape", expected: 2) {
                Benchmark.consume(fields.shape)
            }
        }

        @Test
        func `Shape of a value that can be removed, within another`() {
            let fields = Ory.Change<Swift.String>.fields
            Self.record("Ory.Change.Fields.shape(in:)", expected: 2) {
                var trail = Form.Shape.Trail()
                Benchmark.consume(fields.shape(in: &trail))
            }
        }

        @Test
        func `A choice is read from a flag`() {
            let choice = Ory.Alternatives<Bool>(read: { _ in true }, write: { _ in JSON.null })
            let bytes: [Byte] = "true".utf8.map(Byte.init(bitPattern:))
            Self.record("Ory.Alternatives.parse(_:)", expected: 0) {
                Self.read(choice, bytes)
            }
        }

        private static func read(_ choice: Ory.Alternatives<Bool>, _ bytes: [Byte]) {
            let span = bytes.span
            var stream = JSON.Span.Stream(span)
            do throws(JSON.Error) {
                Benchmark.consume(try choice.parse(&stream))
            } catch {}
        }
    }
#endif
