public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonPatch: Hashable, Sendable, JSON.Coded {
        public var op: Ory.JsonPatch.Op
        public var path: String
        public var from: String?
        public var value: JSON?

        public init(op: Ory.JsonPatch.Op, path: String, from: String? = nil, value: JSON? = nil) {
            self.op = op
            self.path = path
            self.from = from
            self.value = value
        }
    }
}

extension Ory.JsonPatch.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "replace": .replace
            case "move": .move
            case "copy": .copy
            case "test": .test
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .replace: "replace"
        case .move: "move"
        case .copy: "copy"
        case .test: "test"
        case .other(let value): value
        }
    }
}

extension Ory.JsonPatch {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case replace
        case move
        case copy
        case test
        case other(String)
    }
}
