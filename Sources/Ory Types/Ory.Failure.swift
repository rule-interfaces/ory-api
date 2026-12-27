public import Byte
public import IETF_RFC_9110

extension Ory {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, code: String?, reason: String?, content: [Byte])
        case unreachable
        case unreadable
    }
}
