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

extension OryContracts1.Admin.Identities.By {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct External: External.Interface, Sendable {
        public protocol Interface {
            func get(externalId: String, _ query: OryContracts1.Admin.Identities.By.External.Request.GetQuery) async throws(Ory.Failure) -> Ory.Identity
        }
    }
}

extension OryContracts1.Admin.Identities.By.External: HTTP.Interface {}

extension OryContracts1.Admin.Identities.By.External.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/identities/by/external"
        \.externalId
        HTTP.Query.form(OryContracts1.Admin.Identities.By.External.Request.GetQuery.self)
    }
}

extension OryContracts1.Admin.Identities.By.External {
    public enum Request {}
}

extension OryContracts1.Admin.Identities.By.External.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeCredential: [OryContracts1.Admin.Identities.By.External.Request.GetQuery.IncludeCredential]?

        public init(includeCredential: [OryContracts1.Admin.Identities.By.External.Request.GetQuery.IncludeCredential]? = nil) {
            self.includeCredential = includeCredential
        }
    }
}

extension OryContracts1.Admin.Identities.By.External.Request.GetQuery.IncludeCredential {
    public var description: String { rawValue }
}

extension OryContracts1.Admin.Identities.By.External.Request.GetQuery {
    public enum IncludeCredential: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case password
        case oidc
        case totp
        case lookupSecret = "lookup_secret"
        case webauthn
        case code
        case passkey
        case profile
        case saml
        case deviceauthn
        case identifierFirst = "identifier_first"
        case linkRecovery = "link_recovery"
        case codeRecovery = "code_recovery"
    }
}
