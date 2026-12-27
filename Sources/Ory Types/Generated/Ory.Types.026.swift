public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipPatch: Hashable, Sendable, JSON.Coded {
        public var action: Ory.RelationshipPatch.Action?
        public var relationTuple: Ory.Relationship?

        public init(action: Ory.RelationshipPatch.Action? = nil, relationTuple: Ory.Relationship? = nil) {
            self.action = action
            self.relationTuple = relationTuple
        }
    }
}

extension Ory.RelationshipPatch.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "insert": .insert
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .insert: "insert"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension Ory.RelationshipPatch {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case insert
        case delete
        case other(String)
    }
}
