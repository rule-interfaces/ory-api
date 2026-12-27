public import JSON

extension Ory {
    public enum UiNodeAttributes: Hashable, Sendable, JSON.Coded {
        indirect case uiNodeInputAttributes(Ory.UiNodeInputAttributes)
        indirect case uiNodeTextAttributes(Ory.UiNodeTextAttributes)
        indirect case uiNodeImageAttributes(Ory.UiNodeImageAttributes)
        indirect case uiNodeAnchorAttributes(Ory.UiNodeAnchorAttributes)
        indirect case uiNodeScriptAttributes(Ory.UiNodeScriptAttributes)
        indirect case uiNodeDivisionAttributes(Ory.UiNodeDivisionAttributes)
        case other(JSON)
    }
}

extension Ory.UiNodeAttributes {
    public static var coder: Ory.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["node_type"] == .string("script") { return .uiNodeScriptAttributes(try Ory.UiNodeScriptAttributes.coder.parse(json: json)) }
                if json.isObject && json["node_type"] == .string("img") { return .uiNodeImageAttributes(try Ory.UiNodeImageAttributes.coder.parse(json: json)) }
                if json.isObject && json["node_type"] == .string("input") { return .uiNodeInputAttributes(try Ory.UiNodeInputAttributes.coder.parse(json: json)) }
                if json.isObject && json["node_type"] == .string("a") { return .uiNodeAnchorAttributes(try Ory.UiNodeAnchorAttributes.coder.parse(json: json)) }
                if json.isObject && json["node_type"] == .string("text") { return .uiNodeTextAttributes(try Ory.UiNodeTextAttributes.coder.parse(json: json)) }
                if json.isObject && json["node_type"] == .string("div") { return .uiNodeDivisionAttributes(try Ory.UiNodeDivisionAttributes.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .uiNodeInputAttributes(let value): try Ory.UiNodeInputAttributes.coder.json(value)
                case .uiNodeTextAttributes(let value): try Ory.UiNodeTextAttributes.coder.json(value)
                case .uiNodeImageAttributes(let value): try Ory.UiNodeImageAttributes.coder.json(value)
                case .uiNodeAnchorAttributes(let value): try Ory.UiNodeAnchorAttributes.coder.json(value)
                case .uiNodeScriptAttributes(let value): try Ory.UiNodeScriptAttributes.coder.json(value)
                case .uiNodeDivisionAttributes(let value): try Ory.UiNodeDivisionAttributes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
