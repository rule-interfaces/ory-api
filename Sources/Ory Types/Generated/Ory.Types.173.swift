public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContinueWithRedirectBrowserTo: Hashable, Sendable, JSON.Coded {
        public let action: Ory.ContinueWithRedirectBrowserTo.Action
        public var redirectBrowserTo: String

        public init(redirectBrowserTo: String) {
            self.redirectBrowserTo = redirectBrowserTo
            self.action = .redirectBrowserTo
        }

        private init(action: Ory.ContinueWithRedirectBrowserTo.Action, redirectBrowserTo: String) {
            self.action = action
            self.redirectBrowserTo = redirectBrowserTo
        }
    }
}

extension Ory.ContinueWithRedirectBrowserTo.Action {
    public var description: String { rawValue }
}

extension Ory.ContinueWithRedirectBrowserTo {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redirectBrowserTo = "redirect_browser_to"
    }
}
