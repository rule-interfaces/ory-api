public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceAuthorization: Hashable, Sendable, JSON.Coded {
        public var deviceCode: String?
        public var expiresIn: Int64?
        public var interval: Int64?
        public var userCode: String?
        public var verificationUri: String?
        public var verificationUriComplete: String?

        public init(deviceCode: String? = nil, expiresIn: Int64? = nil, interval: Int64? = nil, userCode: String? = nil, verificationUri: String? = nil, verificationUriComplete: String? = nil) {
            self.deviceCode = deviceCode
            self.expiresIn = expiresIn
            self.interval = interval
            self.userCode = userCode
            self.verificationUri = verificationUri
            self.verificationUriComplete = verificationUriComplete
        }
    }
}
