public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionDevice: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var ipAddress: String?
        public var location: String?
        public var userAgent: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, ipAddress: String? = nil, location: String? = nil, userAgent: String? = nil) {
            self.id = id
            self.ipAddress = ipAddress
            self.location = location
            self.userAgent = userAgent
        }
    }
}
