import Ory
import Testing

@Suite struct `Ory.Key Tests` {}

extension `Ory.Key Tests` {
    @Test
    func `a key made from a text or a literal describes itself as that text`() {
        let text: Swift.String = "key"
        let value = Ory.Key(text)
        let literal: Ory.Key = "key"

        #expect(value.description == text)
        #expect(value == Ory.Key(rawValue: text))
        #expect(literal == value)
    }
}
