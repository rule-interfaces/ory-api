public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateIdentityBody: Hashable, Sendable, JSON.Coded {
        public var schemaId: String
        public var traits: JSON
        public var credentials: Ory.IdentityWithCredentials?
        public var externalId: String?
        public var metadataAdmin: JSON?
        public var metadataPublic: JSON?
        public var organizationId: String?
        public var recoveryAddresses: [Ory.RecoveryIdentityAddress]?
        public var region: Ory.CreateIdentityBody.Region?
        public var state: Ory.CreateIdentityBody.State?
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
            region: Ory.CreateIdentityBody.Region? = nil,
            state: Ory.CreateIdentityBody.State? = nil,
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

extension Ory.CreateIdentityBody.Region {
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

extension Ory.CreateIdentityBody.State {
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

extension Ory.CreateIdentityBody {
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

extension Ory.CreateIdentityBody {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
