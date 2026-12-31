import Ory
import Testing

@Suite struct `Ory.Workspace.Key Tests` {}

extension `Ory.Workspace.Key Tests` {
    @Test
    func `a workspace key made from a text or a literal describes itself as that text`() {
        let text: Swift.String = "key"
        let value = Ory.Workspace.Key(text)
        let literal: Ory.Workspace.Key = "key"

        #expect(value.description == text)
        #expect(value == Ory.Workspace.Key(rawValue: text))
        #expect(literal == value)
    }
}
