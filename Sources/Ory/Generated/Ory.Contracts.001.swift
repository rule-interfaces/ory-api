public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Ory_Contracts_1
public import Ory_Contracts_2
public import Ory_Contracts_3

extension OryContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var wellKnown: OryContracts1.WellKnown { get }
            var admin: OryContracts1.Admin { get }
            var credentials: OryContracts1.Credentials { get }
            var elements: OryContracts1.Elements { get }
            var namespaces: OryContracts1.Namespaces { get }
            var oauth2: OryContracts1.Oauth2 { get }
            var opl: OryContracts1.Opl { get }
            var projects: OryContracts2.Projects { get }
            var relationTuples: OryContracts2.RelationTuples { get }
            var schemas: OryContracts2.Schemas { get }
            var selfService: OryContracts2.SelfService { get }
            var sessions: OryContracts2.Sessions { get }
            var userinfo: OryContracts2.Userinfo { get }
            var v2alpha1: OryContracts2.V2alpha1 { get }
            var version: OryContracts3.Version { get }
            var workspaces: OryContracts3.Workspaces { get }
        }
    }
}

extension OryContracts.API: HTTP.Interface {}

extension OryContracts.API {
    public typealias WellKnown = OryContracts1.WellKnown
}

extension OryContracts.API {
    public typealias Admin = OryContracts1.Admin
}

extension OryContracts.API {
    public typealias Credentials = OryContracts1.Credentials
}

extension OryContracts.API {
    public typealias Elements = OryContracts1.Elements
}

extension OryContracts.API {
    public typealias Namespaces = OryContracts1.Namespaces
}

extension OryContracts.API {
    public typealias Oauth2 = OryContracts1.Oauth2
}

extension OryContracts.API {
    public typealias Opl = OryContracts1.Opl
}

extension OryContracts.API {
    public typealias Projects = OryContracts2.Projects
}

extension OryContracts.API {
    public typealias RelationTuples = OryContracts2.RelationTuples
}

extension OryContracts.API {
    public typealias Schemas = OryContracts2.Schemas
}

extension OryContracts.API {
    public typealias SelfService = OryContracts2.SelfService
}

extension OryContracts.API {
    public typealias Sessions = OryContracts2.Sessions
}

extension OryContracts.API {
    public typealias Userinfo = OryContracts2.Userinfo
}

extension OryContracts.API {
    public typealias V2alpha1 = OryContracts2.V2alpha1
}

extension OryContracts.API {
    public typealias Version = OryContracts3.Version
}

extension OryContracts.API {
    public typealias Workspaces = OryContracts3.Workspaces
}
