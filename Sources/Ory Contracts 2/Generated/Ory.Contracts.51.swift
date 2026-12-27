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

extension OryContracts2.SelfService {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verification: Verification.Interface, Sendable {
        public protocol Interface {
            var api: OryContracts2.SelfService.Verification.Api { get }
            var browser: OryContracts2.SelfService.Verification.Browser { get }
            var flows: OryContracts2.SelfService.Verification.Flows { get }
            func update(
                _ query: OryContracts2.SelfService.Verification.Request.UpdateQuery,
                _ headers: OryContracts2.SelfService.Verification.Request.UpdateHeaders,
                _ request: Ory.UpdateVerificationFlowBody
            ) async throws(Ory.Failure) -> Ory.VerificationFlow
        }
    }
}

extension OryContracts2.SelfService.Verification: HTTP.Interface {}

extension OryContracts2.SelfService.Verification.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "self-service/verification"
        HTTP.Query.form(OryContracts2.SelfService.Verification.Request.UpdateQuery.self)
        HTTP.Header.record(OryContracts2.SelfService.Verification.Request.UpdateHeaders.self)
        HTTP.Body.json(Ory.UpdateVerificationFlowBody.self)
    }
}

extension OryContracts2.SelfService.Verification {
    public enum Request {}
}

extension OryContracts2.SelfService.Verification.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var flow: String
        public var token: String?

        public init(flow: String, token: String? = nil) {
            self.flow = flow
            self.token = token
        }
    }
}

extension OryContracts2.SelfService.Verification.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}

extension OryContracts2.SelfService.Verification.Request.UpdateHeaders {
    public static var names: [String] { ["Cookie"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cookie: values.cookie)
    }

    public var values: Values { .init(cookie: cookie) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.SelfService.Verification.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cookie")
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}
