public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLoginFlowWithDeviceAuthnMethod: Hashable, Sendable, JSON.Coded {
        public var clientKeyId: String
        public var method: String
        public var signature: IETF.RFC.`4648`.Base64.Bytes
        public var pinProof: IETF.RFC.`4648`.Base64.Bytes?
        public var transientPayload: JSON?

        public init(clientKeyId: String, method: String, signature: IETF.RFC.`4648`.Base64.Bytes, pinProof: IETF.RFC.`4648`.Base64.Bytes? = nil, transientPayload: JSON? = nil) {
            self.clientKeyId = clientKeyId
            self.method = method
            self.signature = signature
            self.pinProof = pinProof
            self.transientPayload = transientPayload
        }
    }
}
