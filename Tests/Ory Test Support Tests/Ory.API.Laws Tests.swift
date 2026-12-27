import HTTP_Router
import Ory
import Ory_Test_Support
import Testing

@Suite struct `Ory.API.Laws Tests` {
    @Test
    func `a call is read back from the request it writes`() throws {
        #expect(try Ory.API.Laws.reads(.admin(.identities(.list(.init(.init()))))))
    }
}
