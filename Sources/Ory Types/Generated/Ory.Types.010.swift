public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecoveryIdentityAddress: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var via: String
        public var breakGlassForOrganization: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            value: String,
            via: String,
            breakGlassForOrganization: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.value = value
            self.via = via
            self.breakGlassForOrganization = breakGlassForOrganization
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
        }
    }
}
