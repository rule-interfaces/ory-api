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
    public struct Registration: Registration.Interface, Sendable {
        public protocol Interface {
            var api: OryContracts2.SelfService.Registration.Api { get }
            var browser: OryContracts2.SelfService.Registration.Browser { get }
            var flows: OryContracts2.SelfService.Registration.Flows { get }
            func update(
                _ query: OryContracts2.SelfService.Registration.Request.UpdateQuery,
                _ headers: OryContracts2.SelfService.Registration.Request.UpdateHeaders,
                _ request: Ory.UpdateRegistrationFlowBody
            ) async throws(Ory.Failure) -> Ory.SuccessfulNativeRegistration
        }
    }
}

extension OryContracts2.SelfService.Registration: HTTP.Interface {}

extension OryContracts2.SelfService.Registration.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "self-service/registration"
        HTTP.Query.form(OryContracts2.SelfService.Registration.Request.UpdateQuery.self)
        HTTP.Header.record(OryContracts2.SelfService.Registration.Request.UpdateHeaders.self)
        HTTP.Body.json(Ory.UpdateRegistrationFlowBody.self)
    }
}

extension OryContracts2.SelfService.Registration {
    public enum Request {}
}

extension OryContracts2.SelfService.Registration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var flow: String

        public init(flow: String) {
            self.flow = flow
        }
    }
}

extension OryContracts2.SelfService.Registration.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}

extension OryContracts2.SelfService.Registration.Request.UpdateHeaders {
    public static var names: [String] { ["Cookie"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cookie: values.cookie)
    }

    public var values: Values { .init(cookie: cookie) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.SelfService.Registration.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cookie")
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}
