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
    public struct Recovery: Recovery.Interface, Sendable {
        public protocol Interface {
            var api: OryContracts2.SelfService.Recovery.Api { get }
            var browser: OryContracts2.SelfService.Recovery.Browser { get }
            var flows: OryContracts2.SelfService.Recovery.Flows { get }
            func update(
                _ query: OryContracts2.SelfService.Recovery.Request.UpdateQuery,
                _ headers: OryContracts2.SelfService.Recovery.Request.UpdateHeaders,
                _ request: Ory.UpdateRecoveryFlowBody
            ) async throws(Ory.Failure) -> Ory.RecoveryFlow
        }
    }
}

extension OryContracts2.SelfService.Recovery: HTTP.Interface {}

extension OryContracts2.SelfService.Recovery.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "self-service/recovery"
        HTTP.Query.form(OryContracts2.SelfService.Recovery.Request.UpdateQuery.self)
        HTTP.Header.record(OryContracts2.SelfService.Recovery.Request.UpdateHeaders.self)
        HTTP.Body.json(Ory.UpdateRecoveryFlowBody.self)
    }
}

extension OryContracts2.SelfService.Recovery {
    public enum Request {}
}

extension OryContracts2.SelfService.Recovery.Request {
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

extension OryContracts2.SelfService.Recovery.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}

extension OryContracts2.SelfService.Recovery.Request.UpdateHeaders {
    public static var names: [String] { ["Cookie"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cookie: values.cookie)
    }

    public var values: Values { .init(cookie: cookie) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.SelfService.Recovery.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cookie")
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}
