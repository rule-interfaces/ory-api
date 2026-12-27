public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityPatch: Hashable, Sendable, JSON.Coded {
        public var create: Ory.CreateIdentityBody?
        public var patchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(create: Ory.CreateIdentityBody? = nil, patchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.create = create
            self.patchId = patchId
        }
    }
}
