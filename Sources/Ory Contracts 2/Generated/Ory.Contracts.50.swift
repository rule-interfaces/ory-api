import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts2.SelfService.Verification {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flows: Flows.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: OryContracts2.SelfService.Verification.Flows.Request.GetQuery,
                _ headers: OryContracts2.SelfService.Verification.Flows.Request.GetHeaders
            ) async throws(Ory.Failure) -> Ory.VerificationFlow
        }
    }
}

extension OryContracts2.SelfService.Verification.Flows: HTTP.Interface {}

extension OryContracts2.SelfService.Verification.Flows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/verification/flows"
        HTTP.Query.form(OryContracts2.SelfService.Verification.Flows.Request.GetQuery.self)
        HTTP.Header.record(OryContracts2.SelfService.Verification.Flows.Request.GetHeaders.self)
    }
}

extension OryContracts2.SelfService.Verification.Flows {
    public enum Request {}
}

extension OryContracts2.SelfService.Verification.Flows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension OryContracts2.SelfService.Verification.Flows.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}

extension OryContracts2.SelfService.Verification.Flows.Request.GetHeaders {
    public static var names: [String] { ["Cookie"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cookie: values.cookie)
    }

    public var values: Values { .init(cookie: cookie) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.SelfService.Verification.Flows.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cookie")
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}
