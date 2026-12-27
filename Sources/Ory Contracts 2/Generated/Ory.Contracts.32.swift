public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Ory_Types

extension OryContracts2.SelfService.Methods.Saml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Init: Init.Interface, Sendable {
        public protocol Interface {
            func get(provider: String, _ query: OryContracts2.SelfService.Methods.Saml.Init.Request.GetQuery) async throws(Ory.Failure) -> String
            func create(provider: String, _ query: OryContracts2.SelfService.Methods.Saml.Init.Request.CreateQuery) async throws(Ory.Failure) -> String
        }
    }
}

extension OryContracts2.SelfService.Methods.Saml.Init: HTTP.Interface {}

extension OryContracts2.SelfService.Methods.Saml.Init.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/methods/saml/init"
        \.provider
        HTTP.Query.form(OryContracts2.SelfService.Methods.Saml.Init.Request.GetQuery.self)
    }
}

extension OryContracts2.SelfService.Methods.Saml.Init.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "self-service/methods/saml/init"
        \.provider
        HTTP.Query.form(OryContracts2.SelfService.Methods.Saml.Init.Request.CreateQuery.self)
    }
}

extension OryContracts2.SelfService.Methods.Saml.Init {
    public enum Request {}
}

extension OryContracts2.SelfService.Methods.Saml.Init.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var flow: String
        public var purpose: OryContracts2.SelfService.Methods.Saml.Init.Request.GetQuery.Purpose

        public init(flow: String, purpose: OryContracts2.SelfService.Methods.Saml.Init.Request.GetQuery.Purpose) {
            self.flow = flow
            self.purpose = purpose
        }
    }
}

extension OryContracts2.SelfService.Methods.Saml.Init.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var flow: String
        public var purpose: OryContracts2.SelfService.Methods.Saml.Init.Request.CreateQuery.Purpose

        public init(flow: String, purpose: OryContracts2.SelfService.Methods.Saml.Init.Request.CreateQuery.Purpose) {
            self.flow = flow
            self.purpose = purpose
        }
    }
}

extension OryContracts2.SelfService.Methods.Saml.Init.Request.GetQuery.Purpose {
    public var description: String { rawValue }
}

extension OryContracts2.SelfService.Methods.Saml.Init.Request.GetQuery {
    public enum Purpose: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case login
        case registration
    }
}

extension OryContracts2.SelfService.Methods.Saml.Init.Request.CreateQuery.Purpose {
    public var description: String { rawValue }
}

extension OryContracts2.SelfService.Methods.Saml.Init.Request.CreateQuery {
    public enum Purpose: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case login
        case registration
    }
}
