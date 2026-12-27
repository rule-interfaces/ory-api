public import JSON

extension Ory {
    public enum UpdateVerificationFlowBody: Hashable, Sendable, JSON.Coded {
        indirect case updateVerificationFlowWithLinkMethod(Ory.UpdateVerificationFlowWithLinkMethod)
        indirect case updateVerificationFlowWithCodeMethod(Ory.UpdateVerificationFlowWithCodeMethod)
        case other(JSON)
    }
}

extension Ory.UpdateVerificationFlowBody {
    public static var coder: Ory.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["method"] == .string("link") { return .updateVerificationFlowWithLinkMethod(try Ory.UpdateVerificationFlowWithLinkMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("code") { return .updateVerificationFlowWithCodeMethod(try Ory.UpdateVerificationFlowWithCodeMethod.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .updateVerificationFlowWithLinkMethod(let value): try Ory.UpdateVerificationFlowWithLinkMethod.coder.json(value)
                case .updateVerificationFlowWithCodeMethod(let value): try Ory.UpdateVerificationFlowWithCodeMethod.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
