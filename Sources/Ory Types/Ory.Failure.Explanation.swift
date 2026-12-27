import Coder_Macros
public import JSON
public import JSON_Macros

extension Ory.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var error: JSON?
        public var errorDescription: String?
        public var message: String?

        public init(error: JSON? = nil, errorDescription: String? = nil, message: String? = nil) {
            self.error = error
            self.errorDescription = errorDescription
            self.message = message
        }
    }
}

extension Ory.Failure.Explanation {
    public init(code: String?, reason: String?) {
        self.init(error: code.map(JSON.string), errorDescription: reason)
    }

    public var code: String? {
        Swift::String(error?["id"]) ?? Swift::String(error)
    }

    public var reason: String? {
        Swift::String(error?["reason"]) ?? Swift::String(error?["message"]) ?? errorDescription ?? message
    }
}
