#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Ory
    import Ory_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origin of a project`() {
            let project: Ory.Project.Slug = "abcdefghijklmnopqrst"
            Self.record("Ory.origin(of:)", expected: 5) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Ory.origin(of: project))
                } catch {}
            }
        }

        @Test
        func `Origin of the console`() {
            Self.record("Ory.console()", expected: 2) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Ory.console())
                } catch {}
            }
        }

        @Test
        func `Client of a project with its key`() throws {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = try Ory.origin(of: "abcdefghijklmnopqrst")
            let key: Ory.Key = "ory_pat_key"
            Self.record("Ory.client(at: IETF.RFC.`3986`.URI, key: Ory.Key?, over: HTTP.Client)", expected: 15) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Ory.client(at: origin, key: key, over: network))
                } catch {}
            }
        }

        @Test
        func `Client of the console with a workspace key`() throws {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = try Ory.console()
            let key: Ory.Workspace.Key = "ory_wak_key"
            Self.record("Ory.client(at: IETF.RFC.`3986`.URI, key: Ory.Workspace.Key, over: HTTP.Client)", expected: 15) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Ory.client(at: origin, key: key, over: network))
                } catch {}
            }
        }
    }
#endif
