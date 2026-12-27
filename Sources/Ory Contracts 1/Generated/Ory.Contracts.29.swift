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
    public struct Logout: Logout.Interface, Sendable {
        public protocol Interface {
            var accept: OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Accept { get }
            var reject: OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Reject { get }
            func get(_ query: OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Request.GetQuery) async throws(Ory.Failure) -> Ory.OAuth2LogoutRequest
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Logout: HTTP.Interface {}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/oauth2/auth/requests/logout"
        HTTP.Query.form(OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Request.GetQuery.self)
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Logout {
    public enum Request {}
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var logoutChallenge: String

        public init(logoutChallenge: String) {
            self.logoutChallenge = logoutChallenge
        }
    }
}
