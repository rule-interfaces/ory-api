public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiNodeTextAttributes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let nodeType: Ory.UiNodeTextAttributes.NodeType
        public var text: Ory.UiText

        public init(id: String, text: Ory.UiText) {
            self.id = id
            self.text = text
            self.nodeType = .text
        }

        private init(id: String, nodeType: Ory.UiNodeTextAttributes.NodeType, text: Ory.UiText) {
            self.id = id
            self.nodeType = nodeType
            self.text = text
        }
    }
}

extension Ory.UiNodeTextAttributes.NodeType {
    public var description: String { rawValue }
}

extension Ory.UiNodeTextAttributes {
    public enum NodeType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
