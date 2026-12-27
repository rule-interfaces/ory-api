public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContinueWithVerificationUiFlow: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var verifiableAddress: String
        public var url: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, verifiableAddress: String, url: String? = nil) {
            self.id = id
            self.verifiableAddress = verifiableAddress
            self.url = url
        }
    }
}
