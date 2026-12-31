#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Form
    import JSON
    import Ory_Types
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Ory.Change.Fields.shape", expected: 2) { Benchmark.consume(Ory.Change<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Ory.Change.Fields.shape(in:)", expected: 2) { Benchmark.consume(Ory.Change<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                let bytes = [Byte](utf8: "1")
                let coder = Ory.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("Ory.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Ory.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                let value = Swift.Int64(1)
                var buffer = Ory.Alternatives<Swift.Int64>.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Ory.Alternatives.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
