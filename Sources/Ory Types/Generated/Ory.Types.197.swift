public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiNodeDivisionAttributes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let nodeType: Ory.UiNodeDivisionAttributes.NodeType
        public var `class`: String?
        public var data: [String: String]?

        public init(id: String, class: String? = nil, data: [String: String]? = nil) {
            self.id = id
            self.`class` = `class`
            self.data = data
            self.nodeType = .div
        }

        private init(id: String, nodeType: Ory.UiNodeDivisionAttributes.NodeType, class: String?, data: [String: String]?) {
            self.id = id
            self.nodeType = nodeType
            self.`class` = `class`
            self.data = data
        }
    }
}

extension Ory.UiNodeDivisionAttributes.NodeType {
    public var description: String { rawValue }
}

extension Ory.UiNodeDivisionAttributes {
    public enum NodeType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case div
    }
}
