#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Ory
    import Ory_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Ory Tests` {}

    extension `Ory Tests` {
        final class Network: Sendable {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            private let asked = Mutex<[HTTP.Router.Request]>([])
        }
    }

    extension `Ory Tests`.Network {
        func client(answering body: Swift.String) -> HTTP.Client {
            HTTP.Client.answered { request in
                self.asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            }
        }

        var requests: [HTTP.Router.Request] { asked.withLock { $0 } }
    }

    extension `Ory Tests` {
        @Test
        func `a project's client sends a whole request with the API key`() async throws {
            let network = Network()
            let client = try Ory.client(at: Ory.origin(of: "playground"), key: "ory_pat_test", over: network.client(answering: #"{"allowed":true}"#))
            _ = try await Ory.Path(Ory.API(over: client)).relationTuples.check.openapi.create(.init(), .init(namespace: "files", object: "readme", relation: "view", subjectId: "alice"))
            let request = try #require(network.requests.first)

            #expect(request.method == .post)
            #expect(request.target.reference == "https://playground.projects.oryapis.com/relation-tuples/check/openapi")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer ory_pat_test"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"namespace":"files","object":"readme","relation":"view","subject_id":"alice"}"#
            )
        }

        @Test
        func `the console's client sends the workspace API key to the console`() async throws {
            let network = Network()
            let client = try Ory.client(at: Ory.console(), key: Ory.Workspace.Key("ory_wak_test"), over: network.client(answering: #"{"workspaces":[],"has_next_page":false,"next_page_token":""}"#))
            _ = try await Ory.Path(Ory.API(over: client)).workspaces.list(pageSize: 5)
            let request = try #require(network.requests.first)

            #expect(request.method == .get)
            #expect(request.target.reference == "https://api.console.ory.com/workspaces?page_size=5")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer ory_wak_test"])
        }

        @Test
        func `a project's client does not send its key to the console`() async throws {
            let network = Network()
            let client = try Ory.client(at: Ory.origin(of: "playground"), key: "ory_pat_test", over: network.client(answering: "{}"))
            let ory = Ory.Path(Ory.API(over: client))

            await #expect(throws: Ory.Failure.unreachable) {
                _ = try await ory.workspaces.list()
            }
            #expect(network.requests.isEmpty)
        }

        @Test
        func `a client without a key sends no authorization`() async throws {
            let network = Network()
            let client = try Ory.client(at: Ory.origin(of: "playground"), over: network.client(answering: #"{"version":"v1"}"#))
            _ = try await Ory.Path(Ory.API(over: client)).version.get()
            let request = try #require(network.requests.first)

            #expect(request.headers[.authorization].isEmpty)
        }
    }
#endif
