public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiText: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var text: String
        public var type: Ory.UiText.TypeValue
        public var context: JSON?

        public init(id: Int64, text: String, type: Ory.UiText.TypeValue, context: JSON? = nil) {
            self.id = id
            self.text = text
            self.type = type
            self.context = context
        }
    }
}

extension Ory.UiText.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "error": .error
            case "success": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .error: "error"
        case .success: "success"
        case .other(let value): value
        }
    }
}

extension Ory.UiText {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case error
        case success
        case other(String)
    }
}
