public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiNodeAnchorAttributes: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var id: String
        public let nodeType: Ory.UiNodeAnchorAttributes.NodeType
        public var title: Ory.UiText

        public init(href: String, id: String, title: Ory.UiText) {
            self.href = href
            self.id = id
            self.title = title
            self.nodeType = .a
        }

        private init(href: String, id: String, nodeType: Ory.UiNodeAnchorAttributes.NodeType, title: Ory.UiText) {
            self.href = href
            self.id = id
            self.nodeType = nodeType
            self.title = title
        }
    }
}

extension Ory.UiNodeAnchorAttributes.NodeType {
    public var description: String { rawValue }
}

extension Ory.UiNodeAnchorAttributes {
    public enum NodeType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case a
    }
}
