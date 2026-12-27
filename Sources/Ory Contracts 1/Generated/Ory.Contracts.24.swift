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

extension OryContracts1.Admin.Oauth2.Auth.Requests.Login {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accept: Accept.Interface, Sendable {
        public protocol Interface {
            func replace(
                _ query: OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept.Request.ReplaceQuery,
                _ request: OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept.Request.Replace
            ) async throws(Ory.Failure) -> Ory.OAuth2RedirectTo
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept: HTTP.Interface {}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/oauth2/auth/requests/login/accept"
        HTTP.Query.form(OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept.Request.ReplaceQuery.self)
        HTTP.Body.json(OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept.Request.Replace.self)
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept {
    public enum Request {}
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var loginChallenge: String

        public init(loginChallenge: String) {
            self.loginChallenge = loginChallenge
        }
    }
}

extension OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var subject: String
        public var acr: String?
        public var amr: [String]?
        public var context: JSON?
        public var extendSessionLifespan: Bool?
        public var forceSubjectIdentifier: String?
        public var identityProviderSessionId: String?
        public var remember: Bool?
        public var rememberFor: Int64?

        public init(
            subject: String,
            acr: String? = nil,
            amr: [String]? = nil,
            context: JSON? = nil,
            extendSessionLifespan: Bool? = nil,
            forceSubjectIdentifier: String? = nil,
            identityProviderSessionId: String? = nil,
            remember: Bool? = nil,
            rememberFor: Int64? = nil
        ) {
            self.subject = subject
            self.acr = acr
            self.amr = amr
            self.context = context
            self.extendSessionLifespan = extendSessionLifespan
            self.forceSubjectIdentifier = forceSubjectIdentifier
            self.identityProviderSessionId = identityProviderSessionId
            self.remember = remember
            self.rememberFor = rememberFor
        }
    }
}
