public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSettingsFlowWithDeviceAuthnMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var csrfToken: String?
        public var deviceauthnRegister: Ory.UpdateSettingsFlowWithDeviceAuthnMethodRegister?
        public var deviceauthnRemove: String?
        public var rotateSecret: Ory.UpdateSettingsFlowWithDeviceAuthnMethodRotateSecret?
        public var transientPayload: JSON?

        public init(
            method: String,
            csrfToken: String? = nil,
            deviceauthnRegister: Ory.UpdateSettingsFlowWithDeviceAuthnMethodRegister? = nil,
            deviceauthnRemove: String? = nil,
            rotateSecret: Ory.UpdateSettingsFlowWithDeviceAuthnMethodRotateSecret? = nil,
            transientPayload: JSON? = nil
        ) {
            self.method = method
            self.csrfToken = csrfToken
            self.deviceauthnRegister = deviceauthnRegister
            self.deviceauthnRemove = deviceauthnRemove
            self.rotateSecret = rotateSecret
            self.transientPayload = transientPayload
        }
    }
}
