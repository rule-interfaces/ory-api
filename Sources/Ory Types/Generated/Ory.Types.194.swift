public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiNodeImageAttributes: Hashable, Sendable, JSON.Coded {
        public var height: Int64
        public var id: String
        public let nodeType: Ory.UiNodeImageAttributes.NodeType
        public var src: String
        public var width: Int64

        public init(height: Int64, id: String, src: String, width: Int64) {
            self.height = height
            self.id = id
            self.src = src
            self.width = width
            self.nodeType = .img
        }

        private init(height: Int64, id: String, nodeType: Ory.UiNodeImageAttributes.NodeType, src: String, width: Int64) {
            self.height = height
            self.id = id
            self.nodeType = nodeType
            self.src = src
            self.width = width
        }
    }
}

extension Ory.UiNodeImageAttributes.NodeType {
    public var description: String { rawValue }
}

extension Ory.UiNodeImageAttributes {
    public enum NodeType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case img
    }
}
