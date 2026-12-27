public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSettingsFlowWithDeviceAuthnMethodRegister: Hashable, Sendable, JSON.Coded {
        public var deviceName: String
        public var version: Int64
        public var attestationIos: IETF.RFC.`4648`.Base64.Bytes?
        public var certificateChainAndroid: [IETF.RFC.`4648`.Base64.Bytes]?
        public var pinProtected: Bool?
        public var transportPublicKey: IETF.RFC.`4648`.Base64.Bytes?
        public var userVerification: Ory.UpdateSettingsFlowWithDeviceAuthnMethodRegister.UserVerification?

        public init(
            deviceName: String,
            version: Int64,
            attestationIos: IETF.RFC.`4648`.Base64.Bytes? = nil,
            certificateChainAndroid: [IETF.RFC.`4648`.Base64.Bytes]? = nil,
            pinProtected: Bool? = nil,
            transportPublicKey: IETF.RFC.`4648`.Base64.Bytes? = nil,
            userVerification: Ory.UpdateSettingsFlowWithDeviceAuthnMethodRegister.UserVerification? = nil
        ) {
            self.deviceName = deviceName
            self.version = version
            self.attestationIos = attestationIos
            self.certificateChainAndroid = certificateChainAndroid
            self.pinProtected = pinProtected
            self.transportPublicKey = transportPublicKey
            self.userVerification = userVerification
        }
    }
}

extension Ory.UpdateSettingsFlowWithDeviceAuthnMethodRegister.UserVerification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pin": .pin
            case "platform": .platform
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pin: "pin"
        case .platform: "platform"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Ory.UpdateSettingsFlowWithDeviceAuthnMethodRegister {
    public enum UserVerification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pin
        case platform
        case none
        case other(String)
    }
}
