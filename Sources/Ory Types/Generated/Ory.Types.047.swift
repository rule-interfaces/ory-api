public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectApiKey: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var ownerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastCharacters: String?
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            ownerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastCharacters: String? = nil,
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            value: String? = nil
        ) {
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.lastCharacters = lastCharacters
            self.projectId = projectId
            self.updatedAt = updatedAt
            self.value = value
        }
    }
}
