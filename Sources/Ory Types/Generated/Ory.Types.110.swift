public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiContainer: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var method: String
        public var nodes: [Ory.UiNode]
        public var messages: [Ory.UiText]?

        public init(action: String, method: String, nodes: [Ory.UiNode], messages: [Ory.UiText]? = nil) {
            self.action = action
            self.method = method
            self.nodes = nodes
            self.messages = messages
        }
    }
}
