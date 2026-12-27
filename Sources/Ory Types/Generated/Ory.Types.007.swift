public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identity: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var schemaId: String
        public var schemaUrl: String
        public var traits: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var credentials: [String: Ory.IdentityCredentials]?
        public var externalId: String?
        public var metadataAdmin: JSON?
        public var metadataPublic: JSON?
        public var organizationId: String?
        public var recoveryAddresses: [Ory.RecoveryIdentityAddress]?
        public var region: Ory.Identity.Region?
        public var state: Ory.Identity.State?
        public var stateChangedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var verifiableAddresses: [Ory.VerifiableIdentityAddress]?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            schemaId: String,
            schemaUrl: String,
            traits: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            credentials: [String: Ory.IdentityCredentials]? = nil,
            externalId: String? = nil,
            metadataAdmin: JSON? = nil,
            metadataPublic: JSON? = nil,
            organizationId: String? = nil,
            recoveryAddresses: [Ory.RecoveryIdentityAddress]? = nil,
            region: Ory.Identity.Region? = nil,
            state: Ory.Identity.State? = nil,
            stateChangedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            verifiableAddresses: [Ory.VerifiableIdentityAddress]? = nil
        ) {
            self.id = id
            self.schemaId = schemaId
            self.schemaUrl = schemaUrl
            self.traits = traits
            self.createdAt = createdAt
            self.credentials = credentials
            self.externalId = externalId
            self.metadataAdmin = metadataAdmin
            self.metadataPublic = metadataPublic
            self.organizationId = organizationId
            self.recoveryAddresses = recoveryAddresses
            self.region = region
            self.state = state
            self.stateChangedAt = stateChangedAt
            self.updatedAt = updatedAt
            self.verifiableAddresses = verifiableAddresses
        }
    }
}

extension Ory.Identity.Region {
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

extension Ory.Identity.State {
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

extension Ory.Identity {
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

extension Ory.Identity {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
