import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Ory.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Ory.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Ory.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Ory.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        let content = input.content ?? []
        var explanation: Ory.Failure.Explanation?
        if !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Ory.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.code, reason: explanation?.reason, content: content)
    }

    public func serialize(_ output: Ory.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason, let content) = output else { throw .unprintable }
        buffer.status = status
        guard content.isEmpty, code != nil || reason != nil else {
            buffer.content = content.isEmpty ? nil : content
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Ory.Failure.Explanation.coder.serialize(Ory.Failure.Explanation(code: code, reason: reason), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Ory.Failure.Refusal: Swift.Equatable {}
extension Ory.Failure.Refusal: Swift.Hashable {}
