#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Ory

    extension Ory {
        public static func origin(of project: Ory.Project.Slug) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://\(project).projects.oryapis.com")
        }

        public static func console() throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://api.console.ory.com")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: Ory.Key? = nil,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let placed = client.origin(origin)
            guard let key else { return placed }
            return try Ory.authorized(placed, token: key.description)
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: Ory.Workspace.Key,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try Ory.authorized(client.origin(origin), token: key.description)
        }

        private static func authorized(
            _ client: HTTP.Client,
            token: String
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.bearer(bearer)
        }
    }
#endif
