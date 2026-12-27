public import JSON

extension Ory {
    public enum UpdateRecoveryFlowBody: Hashable, Sendable, JSON.Coded {
        indirect case updateRecoveryFlowWithLinkMethod(Ory.UpdateRecoveryFlowWithLinkMethod)
        indirect case updateRecoveryFlowWithCodeMethod(Ory.UpdateRecoveryFlowWithCodeMethod)
        case other(JSON)
    }
}

extension Ory.UpdateRecoveryFlowBody {
    public static var coder: Ory.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["method"] == .string("link") { return .updateRecoveryFlowWithLinkMethod(try Ory.UpdateRecoveryFlowWithLinkMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("code") { return .updateRecoveryFlowWithCodeMethod(try Ory.UpdateRecoveryFlowWithCodeMethod.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .updateRecoveryFlowWithLinkMethod(let value): try Ory.UpdateRecoveryFlowWithLinkMethod.coder.json(value)
                case .updateRecoveryFlowWithCodeMethod(let value): try Ory.UpdateRecoveryFlowWithCodeMethod.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
