public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiNodeInputAttributesOption: Hashable, Sendable, JSON.Coded {
        public var value: JSON

        public init(value: JSON) {
            self.value = value
        }
    }
}
