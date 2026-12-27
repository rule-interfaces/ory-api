public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiNodeScriptAttributes: Hashable, Sendable, JSON.Coded {
        public var async: Bool
        public var crossorigin: String
        public var id: String
        public var integrity: String
        public let nodeType: Ory.UiNodeScriptAttributes.NodeType
        public var nonce: String
        public var referrerpolicy: String
        public var src: String
        public var type: String

        public init(async: Bool, crossorigin: String, id: String, integrity: String, nonce: String, referrerpolicy: String, src: String, type: String) {
            self.async = async
            self.crossorigin = crossorigin
            self.id = id
            self.integrity = integrity
            self.nonce = nonce
            self.referrerpolicy = referrerpolicy
            self.src = src
            self.type = type
            self.nodeType = .script
        }

        private init(async: Bool, crossorigin: String, id: String, integrity: String, nodeType: Ory.UiNodeScriptAttributes.NodeType, nonce: String, referrerpolicy: String, src: String, type: String) {
            self.async = async
            self.crossorigin = crossorigin
            self.id = id
            self.integrity = integrity
            self.nodeType = nodeType
            self.nonce = nonce
            self.referrerpolicy = referrerpolicy
            self.src = src
            self.type = type
        }
    }
}

extension Ory.UiNodeScriptAttributes.NodeType {
    public var description: String { rawValue }
}

extension Ory.UiNodeScriptAttributes {
    public enum NodeType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case script
    }
}
