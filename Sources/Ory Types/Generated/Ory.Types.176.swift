public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSettingsFlowWithDeviceAuthnMethodRotateSecret: Hashable, Sendable, JSON.Coded {
        public var clientKeyId: String
        public var signature: IETF.RFC.`4648`.Base64.Bytes
        public var transportPublicKey: IETF.RFC.`4648`.Base64.Bytes

        public init(clientKeyId: String, signature: IETF.RFC.`4648`.Base64.Bytes, transportPublicKey: IETF.RFC.`4648`.Base64.Bytes) {
            self.clientKeyId = clientKeyId
            self.signature = signature
            self.transportPublicKey = transportPublicKey
        }
    }
}
