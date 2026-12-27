public import Form
public import JSON

extension Ory {
    public static let origins: [String] = ["https://api.console.ory.com"]
}

extension Ory {
    public struct Alternatives<Output>: Sendable {
        let read: @Sendable (JSON) throws(JSON.Error) -> Output
        let write: @Sendable (Output) throws(JSON.Error) -> JSON

        public init(
            read: @escaping @Sendable (JSON) throws(JSON.Error) -> Output,
            write: @escaping @Sendable (Output) throws(JSON.Error) -> JSON
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension Ory.Alternatives: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Output { try read(try JSON.coder.parse(&input)) }

    public func serialize(_ output: borrowing Output, into buffer: inout [UInt8]) throws(JSON.Error) {
        JSON.Encode.encode(try write(copy output).value, into: &buffer)
    }
}

extension Ory {
    public enum Change<Value: Hashable & Sendable>: Hashable, Sendable {
        case removed
        case set(Value)
    }
}

extension Ory.Change: Form.Coded where Value: Form.Coded {
    public struct Fields: Form.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var fields: Fields { Fields() }
}

extension Ory.Change.Fields {
    public typealias Input = Form.Node
    public typealias Output = Ory.Change<Value>
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public var shape: Form.Shape {
        var trail = Form.Shape.Trail()
        return shape(in: &trail)
    }

    public func shape(in trail: inout Form.Shape.Trail) -> Form.Shape { .removable(Value.fields.shape(in: &trail)) }

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Ory.Change<Value> {
        input == .value("") ? .removed : .set(try Value.fields.parse(&input))
    }

    public func serialize(_ output: borrowing Ory.Change<Value>, into buffer: inout Form.Node) throws(Form.Error) {
        switch copy output {
        case .removed: buffer = .value("")
        case .set(let value): try Value.fields.serialize(value, into: &buffer)
        }
    }
}
