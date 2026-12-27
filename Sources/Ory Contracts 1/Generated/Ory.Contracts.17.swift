public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ory_Types

extension OryContracts1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Identities: Identities.Interface, Sendable {
        public protocol Interface {
            var by: OryContracts1.Admin.Identities.By { get }
            var credentials: OryContracts1.Admin.Identities.Credentials { get }
            var sessions: OryContracts1.Admin.Identities.Sessions { get }
            func list(_ query: OryContracts1.Admin.Identities.Request.ListQuery) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Admin.Identities.Reply.ListHeaders, [Ory.Identity]>
            func create(_ request: OryContracts1.Admin.Identities.Request.Create) async throws(Ory.Failure) -> Ory.Identity
            func update(_ request: OryContracts1.Admin.Identities.Request.UpdateRequest) async throws(Ory.Failure) -> Ory.BatchPatchIdentitiesResponse
            func get(id: String, _ query: OryContracts1.Admin.Identities.Request.GetQuery) async throws(Ory.Failure) -> Ory.Identity
            func replace(id: String, _ request: OryContracts1.Admin.Identities.Request.Replace) async throws(Ory.Failure) -> Ory.Identity
            func update(id: String, _ request: [Ory.JsonPatch]) async throws(Ory.Failure) -> Ory.Identity
            func delete(id: String) async throws(Ory.Failure)
        }
    }
}

extension OryContracts1.Admin.Identities: HTTP.Interface {}

extension OryContracts1.Admin.Identities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/identities"
        HTTP.Query.form(OryContracts1.Admin.Identities.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OryContracts1.Admin.Identities.Reply.ListHeaders>, HTTP.Reply.JSON<[Ory.Identity].Codec>>, Ory.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OryContracts1.Admin.Identities.Reply.ListHeaders.self), HTTP.Reply.JSON([Ory.Identity].coder)), or: Ory.Failure.refusal)
    }
}

extension OryContracts1.Admin.Identities.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/identities"
        HTTP.Body.json(OryContracts1.Admin.Identities.Request.Create.self)
    }
}

extension OryContracts1.Admin.Identities.UpdateRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "admin/identities"
        HTTP.Body.json(OryContracts1.Admin.Identities.Request.UpdateRequest.self)
    }
}

extension OryContracts1.Admin.Identities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/identities"
        \.id
        HTTP.Query.form(OryContracts1.Admin.Identities.Request.GetQuery.self)
    }
}

extension OryContracts1.Admin.Identities.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/identities"
        \.id
        HTTP.Body.json(OryContracts1.Admin.Identities.Request.Replace.self)
    }
}

extension OryContracts1.Admin.Identities.UpdateId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "admin/identities"
        \.id
        HTTP.Body.json([Ory.JsonPatch].self)
    }
}

extension OryContracts1.Admin.Identities.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/identities"
        \.id
    }
}

extension OryContracts1.Admin.Identities {
    public enum Request {}
}

extension OryContracts1.Admin.Identities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var pageSize: Int64?
        public var pageToken: String?
        public var consistency: Ory.Change<OryContracts1.Admin.Identities.Request.ListQuery.Consistency>?
        public var ids: [String]?
        public var externalIds: [String]?
        public var credentialsIdentifier: String?
        public var previewCredentialsIdentifierSimilar: String?
        public var includeCredential: [String]?
        public var organizationId: String?

        public init(
            perPage: Int64? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            consistency: Ory.Change<OryContracts1.Admin.Identities.Request.ListQuery.Consistency>? = nil,
            ids: [String]? = nil,
            externalIds: [String]? = nil,
            credentialsIdentifier: String? = nil,
            previewCredentialsIdentifierSimilar: String? = nil,
            includeCredential: [String]? = nil,
            organizationId: String? = nil
        ) {
            self.perPage = perPage
            self.page = page
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.consistency = consistency
            self.ids = ids
            self.externalIds = externalIds
            self.credentialsIdentifier = credentialsIdentifier
            self.previewCredentialsIdentifierSimilar = previewCredentialsIdentifierSimilar
            self.includeCredential = includeCredential
            self.organizationId = organizationId
        }
    }
}

extension OryContracts1.Admin.Identities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var schemaId: String
        public var traits: JSON
        public var credentials: Ory.IdentityWithCredentials?
        public var externalId: String?
        public var metadataAdmin: JSON?
        public var metadataPublic: JSON?
        public var organizationId: String?
        public var recoveryAddresses: [Ory.RecoveryIdentityAddress]?
        public var region: OryContracts1.Admin.Identities.Request.Create.Region?
        public var state: OryContracts1.Admin.Identities.Request.Create.State?
        public var verifiableAddresses: [Ory.VerifiableIdentityAddress]?

        public init(
            schemaId: String,
            traits: JSON,
            credentials: Ory.IdentityWithCredentials? = nil,
            externalId: String? = nil,
            metadataAdmin: JSON? = nil,
            metadataPublic: JSON? = nil,
            organizationId: String? = nil,
            recoveryAddresses: [Ory.RecoveryIdentityAddress]? = nil,
            region: OryContracts1.Admin.Identities.Request.Create.Region? = nil,
            state: OryContracts1.Admin.Identities.Request.Create.State? = nil,
            verifiableAddresses: [Ory.VerifiableIdentityAddress]? = nil
        ) {
            self.schemaId = schemaId
            self.traits = traits
            self.credentials = credentials
            self.externalId = externalId
            self.metadataAdmin = metadataAdmin
            self.metadataPublic = metadataPublic
            self.organizationId = organizationId
            self.recoveryAddresses = recoveryAddresses
            self.region = region
            self.state = state
            self.verifiableAddresses = verifiableAddresses
        }
    }
}

extension OryContracts1.Admin.Identities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRequest: Hashable, Sendable, JSON.Coded {
        public var identities: [Ory.IdentityPatch]?
        public var withPartialInserts: Bool?

        public init(identities: [Ory.IdentityPatch]? = nil, withPartialInserts: Bool? = nil) {
            self.identities = identities
            self.withPartialInserts = withPartialInserts
        }
    }
}

extension OryContracts1.Admin.Identities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeCredential: [OryContracts1.Admin.Identities.Request.GetQuery.IncludeCredential]?

        public init(includeCredential: [OryContracts1.Admin.Identities.Request.GetQuery.IncludeCredential]? = nil) {
            self.includeCredential = includeCredential
        }
    }
}

extension OryContracts1.Admin.Identities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var schemaId: String
        public var state: OryContracts1.Admin.Identities.Request.Replace.State
        public var traits: JSON
        public var credentials: Ory.IdentityWithCredentials?
        public var externalId: String?
        public var metadataAdmin: JSON?
        public var metadataPublic: JSON?
        public var region: OryContracts1.Admin.Identities.Request.Replace.Region?

        public init(
            schemaId: String,
            state: OryContracts1.Admin.Identities.Request.Replace.State,
            traits: JSON,
            credentials: Ory.IdentityWithCredentials? = nil,
            externalId: String? = nil,
            metadataAdmin: JSON? = nil,
            metadataPublic: JSON? = nil,
            region: OryContracts1.Admin.Identities.Request.Replace.Region? = nil
        ) {
            self.schemaId = schemaId
            self.state = state
            self.traits = traits
            self.credentials = credentials
            self.externalId = externalId
            self.metadataAdmin = metadataAdmin
            self.metadataPublic = metadataPublic
            self.region = region
        }
    }
}

extension OryContracts1.Admin.Identities {
    public enum Reply {}
}

extension OryContracts1.Admin.Identities.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OryContracts1.Admin.Identities.Request.ListQuery.Consistency {
    public var description: String { rawValue }
}

extension OryContracts1.Admin.Identities.Request.ListQuery {
    public enum Consistency: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case strong
        case eventual
    }
}

extension OryContracts1.Admin.Identities.Reply.ListHeaders {
    public static var names: [String] { ["link"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts1.Admin.Identities.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OryContracts1.Admin.Identities.Request.Create.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu-central": .euCentral
            case "asia-northeast": .asiaNortheast
            case "us-east": .usEast
            case "us-west": .usWest
            case "eu": .eu
            case "asia": .asia
            case "us": .us
            case "global": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .euCentral: "eu-central"
        case .asiaNortheast: "asia-northeast"
        case .usEast: "us-east"
        case .usWest: "us-west"
        case .eu: "eu"
        case .asia: "asia"
        case .us: "us"
        case .global: "global"
        case .other(let value): value
        }
    }
}

extension OryContracts1.Admin.Identities.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension OryContracts1.Admin.Identities.Request.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case euCentral
        case asiaNortheast
        case usEast
        case usWest
        case eu
        case asia
        case us
        case global
        case other(String)
    }
}

extension OryContracts1.Admin.Identities.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension OryContracts1.Admin.Identities.Request.GetQuery.IncludeCredential {
    public var description: String { rawValue }
}

extension OryContracts1.Admin.Identities.Request.GetQuery {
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

extension OryContracts1.Admin.Identities.Request.Replace.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu-central": .euCentral
            case "asia-northeast": .asiaNortheast
            case "us-east": .usEast
            case "us-west": .usWest
            case "eu": .eu
            case "asia": .asia
            case "us": .us
            case "global": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .euCentral: "eu-central"
        case .asiaNortheast: "asia-northeast"
        case .usEast: "us-east"
        case .usWest: "us-west"
        case .eu: "eu"
        case .asia: "asia"
        case .us: "us"
        case .global: "global"
        case .other(let value): value
        }
    }
}

extension OryContracts1.Admin.Identities.Request.Replace.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension OryContracts1.Admin.Identities.Request.Replace {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case euCentral
        case asiaNortheast
        case usEast
        case usWest
        case eu
        case asia
        case us
        case global
        case other(String)
    }
}

extension OryContracts1.Admin.Identities.Request.Replace {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
