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

extension OryContracts1.Admin.Oauth2.Auth.Requests.Logout {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accept: Accept.Interface, Sendable {
        public protocol Interface {
            func replace(_ query: OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Accept.Request.ReplaceQuery) async throws(Ory.Failure) -> Ory.OAuth2RedirectTo
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Accept: HTTP.Interface {}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Accept.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/oauth2/auth/requests/logout/accept"
        HTTP.Query.form(OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Accept.Request.ReplaceQuery.self)
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Accept {
    public enum Request {}
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Accept.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var logoutChallenge: String

        public init(logoutChallenge: String) {
            self.logoutChallenge = logoutChallenge
        }
    }
}
