public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEventStreams: Hashable, Sendable, JSON.Coded {
        public var eventStreams: [Ory.EventStream]?

        public init(eventStreams: [Ory.EventStream]? = nil) {
            self.eventStreams = eventStreams
        }
    }
}
