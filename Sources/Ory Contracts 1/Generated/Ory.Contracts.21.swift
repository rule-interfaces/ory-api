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

extension OryContracts1.Admin.Oauth2.Auth.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Consent: Consent.Interface, Sendable {
        public protocol Interface {
            var accept: OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Accept { get }
            var reject: OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Reject { get }
            func get(_ query: OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Request.GetQuery) async throws(Ory.Failure) -> Ory.OAuth2ConsentRequest
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent: HTTP.Interface {}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/oauth2/auth/requests/consent"
        HTTP.Query.form(OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Request.GetQuery.self)
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent {
    public enum Request {}
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var consentChallenge: String

        public init(consentChallenge: String) {
            self.consentChallenge = consentChallenge
        }
    }
}
