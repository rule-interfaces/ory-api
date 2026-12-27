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

extension OryContracts1.Admin.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifespans: Lifespans.Interface, Sendable {
        public protocol Interface {
            func replace(
                id: String,
                _ query: OryContracts1.Admin.Clients.Lifespans.Request.ReplaceQuery,
                _ request: OryContracts1.Admin.Clients.Lifespans.Request.Replace
            ) async throws(Ory.Failure) -> Ory.OAuth2Client
        }
    }
}

extension OryContracts1.Admin.Clients.Lifespans: HTTP.Interface {}

extension OryContracts1.Admin.Clients.Lifespans.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/clients"
        \.id
        "lifespans"
        HTTP.Query.form(OryContracts1.Admin.Clients.Lifespans.Request.ReplaceQuery.self)
        HTTP.Body.json(OryContracts1.Admin.Clients.Lifespans.Request.Replace.self)
    }
}

extension OryContracts1.Admin.Clients.Lifespans {
    public enum Request {}
}

extension OryContracts1.Admin.Clients.Lifespans.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var clientId: String?

        public init(clientId: String? = nil) {
            self.clientId = clientId
        }
    }
}

extension OryContracts1.Admin.Clients.Lifespans.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var authorizationCodeGrantAccessTokenLifespan: String?
        public var authorizationCodeGrantIdTokenLifespan: String?
        public var authorizationCodeGrantRefreshTokenLifespan: String?
        public var clientCredentialsGrantAccessTokenLifespan: String?
        public var deviceAuthorizationGrantAccessTokenLifespan: String?
        public var deviceAuthorizationGrantIdTokenLifespan: String?
        public var deviceAuthorizationGrantRefreshTokenLifespan: String?
        public var implicitGrantAccessTokenLifespan: String?
        public var implicitGrantIdTokenLifespan: String?
        public var jwtBearerGrantAccessTokenLifespan: String?
        public var refreshTokenGrantAccessTokenLifespan: String?
        public var refreshTokenGrantIdTokenLifespan: String?
        public var refreshTokenGrantRefreshTokenLifespan: String?

        public init(
            authorizationCodeGrantAccessTokenLifespan: String? = nil,
            authorizationCodeGrantIdTokenLifespan: String? = nil,
            authorizationCodeGrantRefreshTokenLifespan: String? = nil,
            clientCredentialsGrantAccessTokenLifespan: String? = nil,
            deviceAuthorizationGrantAccessTokenLifespan: String? = nil,
            deviceAuthorizationGrantIdTokenLifespan: String? = nil,
            deviceAuthorizationGrantRefreshTokenLifespan: String? = nil,
            implicitGrantAccessTokenLifespan: String? = nil,
            implicitGrantIdTokenLifespan: String? = nil,
            jwtBearerGrantAccessTokenLifespan: String? = nil,
            refreshTokenGrantAccessTokenLifespan: String? = nil,
            refreshTokenGrantIdTokenLifespan: String? = nil,
            refreshTokenGrantRefreshTokenLifespan: String? = nil
        ) {
            self.authorizationCodeGrantAccessTokenLifespan = authorizationCodeGrantAccessTokenLifespan
            self.authorizationCodeGrantIdTokenLifespan = authorizationCodeGrantIdTokenLifespan
            self.authorizationCodeGrantRefreshTokenLifespan = authorizationCodeGrantRefreshTokenLifespan
            self.clientCredentialsGrantAccessTokenLifespan = clientCredentialsGrantAccessTokenLifespan
            self.deviceAuthorizationGrantAccessTokenLifespan = deviceAuthorizationGrantAccessTokenLifespan
            self.deviceAuthorizationGrantIdTokenLifespan = deviceAuthorizationGrantIdTokenLifespan
            self.deviceAuthorizationGrantRefreshTokenLifespan = deviceAuthorizationGrantRefreshTokenLifespan
            self.implicitGrantAccessTokenLifespan = implicitGrantAccessTokenLifespan
            self.implicitGrantIdTokenLifespan = implicitGrantIdTokenLifespan
            self.jwtBearerGrantAccessTokenLifespan = jwtBearerGrantAccessTokenLifespan
            self.refreshTokenGrantAccessTokenLifespan = refreshTokenGrantAccessTokenLifespan
            self.refreshTokenGrantIdTokenLifespan = refreshTokenGrantIdTokenLifespan
            self.refreshTokenGrantRefreshTokenLifespan = refreshTokenGrantRefreshTokenLifespan
        }
    }
}
