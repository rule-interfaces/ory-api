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
    public struct Login: Login.Interface, Sendable {
        public protocol Interface {
            var accept: OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept { get }
            var reject: OryContracts1.Admin.Oauth2.Auth.Requests.Login.Reject { get }
            func get(_ query: OryContracts1.Admin.Oauth2.Auth.Requests.Login.Request.GetQuery) async throws(Ory.Failure) -> Ory.OAuth2LoginRequest
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Login: HTTP.Interface {}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Login.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/oauth2/auth/requests/login"
        HTTP.Query.form(OryContracts1.Admin.Oauth2.Auth.Requests.Login.Request.GetQuery.self)
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Login {
    public enum Request {}
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Login.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var loginChallenge: String

        public init(loginChallenge: String) {
            self.loginChallenge = loginChallenge
        }
    }
}
