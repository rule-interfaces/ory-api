public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiNodeMeta: Hashable, Sendable, JSON.Coded {
        public var label: Ory.UiText?

        public init(label: Ory.UiText? = nil) {
            self.label = label
        }
    }
}
