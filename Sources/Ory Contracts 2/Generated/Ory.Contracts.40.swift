public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts2.SelfService.Registration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OryContracts2.SelfService.Registration.Api.Request.GetQuery) async throws(Ory.Failure) -> Ory.RegistrationFlow
        }
    }
}

extension OryContracts2.SelfService.Registration.Api: HTTP.Interface {}

extension OryContracts2.SelfService.Registration.Api.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/registration/api"
        HTTP.Query.form(OryContracts2.SelfService.Registration.Api.Request.GetQuery.self)
    }
}

extension OryContracts2.SelfService.Registration.Api {
    public enum Request {}
}

extension OryContracts2.SelfService.Registration.Api.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var returnSessionTokenExchangeCode: Bool?
        public var returnTo: String?
        public var organization: String?
        public var identitySchema: String?

        public init(returnSessionTokenExchangeCode: Bool? = nil, returnTo: String? = nil, organization: String? = nil, identitySchema: String? = nil) {
            self.returnSessionTokenExchangeCode = returnSessionTokenExchangeCode
            self.returnTo = returnTo
            self.organization = organization
            self.identitySchema = identitySchema
        }
    }
}
