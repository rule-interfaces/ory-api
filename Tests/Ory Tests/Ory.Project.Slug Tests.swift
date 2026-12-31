import Ory
import Testing

@Suite struct `Ory.Project.Slug Tests` {}

extension `Ory.Project.Slug Tests` {
    @Test
    func `a slug made from a text or a literal describes itself as that text`() {
        let text: Swift.String = "slug"
        let value = Ory.Project.Slug(text)
        let literal: Ory.Project.Slug = "slug"

        #expect(value.description == text)
        #expect(value == Ory.Project.Slug(rawValue: text))
        #expect(literal == value)
    }
}
