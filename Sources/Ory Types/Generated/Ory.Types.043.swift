public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var domains: [String]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var label: String
        public var defaultRegion: Ory.Organization.DefaultRegion?
        public var sessionLifespan: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            domains: [String],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            label: String,
            defaultRegion: Ory.Organization.DefaultRegion? = nil,
            sessionLifespan: String? = nil
        ) {
            self.createdAt = createdAt
            self.domains = domains
            self.id = id
            self.label = label
            self.defaultRegion = defaultRegion
            self.sessionLifespan = sessionLifespan
        }
    }
}

extension Ory.Organization.DefaultRegion {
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

extension Ory.Organization {
    public enum DefaultRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
