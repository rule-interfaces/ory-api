public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpandedPermissionTree: Hashable, Sendable, JSON.Coded {
        public var type: Ory.ExpandedPermissionTree.TypeValue
        public var children: [Ory.ExpandedPermissionTree]?
        public var tuple: Ory.Relationship?

        public init(type: Ory.ExpandedPermissionTree.TypeValue, children: [Ory.ExpandedPermissionTree]? = nil, tuple: Ory.Relationship? = nil) {
            self.type = type
            self.children = children
            self.tuple = tuple
        }
    }
}

extension Ory.ExpandedPermissionTree.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "union": .union
            case "exclusion": .exclusion
            case "intersection": .intersection
            case "leaf": .leaf
            case "tuple_to_subject_set": .tupleToSubjectSet
            case "computed_subject_set": .computedSubjectSet
            case "not": .not
            case "unspecified": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .union: "union"
        case .exclusion: "exclusion"
        case .intersection: "intersection"
        case .leaf: "leaf"
        case .tupleToSubjectSet: "tuple_to_subject_set"
        case .computedSubjectSet: "computed_subject_set"
        case .not: "not"
        case .unspecified: "unspecified"
        case .other(let value): value
        }
    }
}

extension Ory.ExpandedPermissionTree {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case union
        case exclusion
        case intersection
        case leaf
        case tupleToSubjectSet
        case computedSubjectSet
        case not
        case unspecified
        case other(String)
    }
}
