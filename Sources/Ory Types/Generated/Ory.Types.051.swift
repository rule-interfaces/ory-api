public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicOrganization: Hashable, Sendable, JSON.Coded {
        public var domains: [String]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var label: String
        public var defaultRegion: Ory.BasicOrganization.DefaultRegion?
        public var sessionLifespan: String?

        public init(domains: [String], id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, label: String, defaultRegion: Ory.BasicOrganization.DefaultRegion? = nil, sessionLifespan: String? = nil) {
            self.domains = domains
            self.id = id
            self.label = label
            self.defaultRegion = defaultRegion
            self.sessionLifespan = sessionLifespan
        }
    }
}

extension Ory.BasicOrganization.DefaultRegion {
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

extension Ory.BasicOrganization {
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
