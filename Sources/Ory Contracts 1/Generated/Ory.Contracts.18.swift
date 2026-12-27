public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ory_Types

extension OryContracts1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func get(set: String) async throws(Ory.Failure) -> Ory.JsonWebKeySet
            func create(set: String, _ request: OryContracts1.Admin.Keys.Request.Create) async throws(Ory.Failure) -> Ory.JsonWebKeySet
            func replace(set: String, _ request: OryContracts1.Admin.Keys.Request.ReplaceSetRequest) async throws(Ory.Failure) -> Ory.JsonWebKeySet
            func delete(set: String) async throws(Ory.Failure)
            func get(set: String, kid: String) async throws(Ory.Failure) -> Ory.JsonWebKeySet
            func replace(set: String, kid: String, _ request: OryContracts1.Admin.Keys.Request.ReplaceSetKid) async throws(Ory.Failure) -> Ory.JsonWebKey
            func delete(set: String, kid: String) async throws(Ory.Failure)
        }
    }
}

extension OryContracts1.Admin.Keys: HTTP.Interface {}

extension OryContracts1.Admin.Keys.GetSet: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/keys"
        \.set
    }
}

extension OryContracts1.Admin.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/keys"
        \.set
        HTTP.Body.json(OryContracts1.Admin.Keys.Request.Create.self)
    }
}

extension OryContracts1.Admin.Keys.ReplaceSetRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/keys"
        \.set
        HTTP.Body.json(OryContracts1.Admin.Keys.Request.ReplaceSetRequest.self)
    }
}

extension OryContracts1.Admin.Keys.DeleteSet: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/keys"
        \.set
    }
}

extension OryContracts1.Admin.Keys.GetSetKid: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/keys"
        \.set
        \.kid
    }
}

extension OryContracts1.Admin.Keys.ReplaceSetKid: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/keys"
        \.set
        \.kid
        HTTP.Body.json(OryContracts1.Admin.Keys.Request.ReplaceSetKid.self)
    }
}

extension OryContracts1.Admin.Keys.DeleteSetKid: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/keys"
        \.set
        \.kid
    }
}

extension OryContracts1.Admin.Keys {
    public enum Request {}
}

extension OryContracts1.Admin.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var alg: String
        public var kid: String
        public var use: String

        public init(alg: String, kid: String, use: String) {
            self.alg = alg
            self.kid = kid
            self.use = use
        }
    }
}

extension OryContracts1.Admin.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceSetRequest: Hashable, Sendable, JSON.Coded {
        public var keys: [Ory.JsonWebKey]?
        @Rest
        public var additional: [String: JSON]

        public init(keys: [Ory.JsonWebKey]? = nil, additional: [String: JSON] = [:]) {
            self.keys = keys
            self.additional = additional
        }
    }
}

extension OryContracts1.Admin.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceSetKid: Hashable, Sendable, JSON.Coded {
        public var kty: String
        public var alg: String?
        public var kid: String?
        public var use: String?
        @Rest
        public var additional: [String: JSON]

        public init(kty: String, alg: String? = nil, kid: String? = nil, use: String? = nil, additional: [String: JSON] = [:]) {
            self.kty = kty
            self.alg = alg
            self.kid = kid
            self.use = use
            self.additional = additional
        }
    }
}
