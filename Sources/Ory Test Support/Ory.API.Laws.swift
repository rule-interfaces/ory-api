public import Ory

extension Ory.API {
    public enum Laws {}
}

extension Ory.API.Laws {
    public static func reads(_ call: Ory.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Ory.API.router)
    }
}
