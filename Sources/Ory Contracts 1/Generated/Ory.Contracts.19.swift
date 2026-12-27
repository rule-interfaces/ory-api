public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ory_Types

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accept: Accept.Interface, Sendable {
        public protocol Interface {
            func replace(
                _ query: OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Accept.Request.ReplaceQuery,
                _ request: OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Accept.Request.Replace
            ) async throws(Ory.Failure) -> Ory.OAuth2RedirectTo
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Accept: HTTP.Interface {}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Accept.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/oauth2/auth/requests/consent/accept"
        HTTP.Query.form(OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Accept.Request.ReplaceQuery.self)
        HTTP.Body.json(OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Accept.Request.Replace.self)
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Accept {
    public enum Request {}
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Accept.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var consentChallenge: String

        public init(consentChallenge: String) {
            self.consentChallenge = consentChallenge
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Consent.Accept.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var context: JSON?
        public var grantAccessTokenAudience: [String]?
        public var grantScope: [String]?
        public var remember: Bool?
        public var rememberFor: Int64?
        public var session: Ory.AcceptOAuth2ConsentRequestSession?

        public init(
            context: JSON? = nil,
            grantAccessTokenAudience: [String]? = nil,
            grantScope: [String]? = nil,
            remember: Bool? = nil,
            rememberFor: Int64? = nil,
            session: Ory.AcceptOAuth2ConsentRequestSession? = nil
        ) {
            self.context = context
            self.grantAccessTokenAudience = grantAccessTokenAudience
            self.grantScope = grantScope
            self.remember = remember
            self.rememberFor = rememberFor
            self.session = session
        }
    }
}
