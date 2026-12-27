public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElementsConfiguration: Hashable, Sendable, JSON.Coded {
        public var defaultRedirectUrl: String
        public var errorUiUrl: String
        public var hideOryBranding: Bool
        public var hideRegistrationLink: Bool
        public var loginUiUrl: String
        public var name: String
        public var recoveryEnabled: Bool
        public var recoveryUiUrl: String
        public var registrationEnabled: Bool
        public var registrationUiUrl: String
        public var settingsUiUrl: String
        public var showLastUsedMethod: Bool
        public var verificationEnabled: Bool
        public var verificationUiUrl: String
        public var contactUrl: String?
        public var logoDarkUrl: String?
        public var logoLightUrl: String?
        public var privacyPolicyUrl: String?
        public var termsOfServiceUrl: String?

        public init(
            defaultRedirectUrl: String,
            errorUiUrl: String,
            hideOryBranding: Bool,
            hideRegistrationLink: Bool,
            loginUiUrl: String,
            name: String,
            recoveryEnabled: Bool,
            recoveryUiUrl: String,
            registrationEnabled: Bool,
            registrationUiUrl: String,
            settingsUiUrl: String,
            showLastUsedMethod: Bool,
            verificationEnabled: Bool,
            verificationUiUrl: String,
            contactUrl: String? = nil,
            logoDarkUrl: String? = nil,
            logoLightUrl: String? = nil,
            privacyPolicyUrl: String? = nil,
            termsOfServiceUrl: String? = nil
        ) {
            self.defaultRedirectUrl = defaultRedirectUrl
            self.errorUiUrl = errorUiUrl
            self.hideOryBranding = hideOryBranding
            self.hideRegistrationLink = hideRegistrationLink
            self.loginUiUrl = loginUiUrl
            self.name = name
            self.recoveryEnabled = recoveryEnabled
            self.recoveryUiUrl = recoveryUiUrl
            self.registrationEnabled = registrationEnabled
            self.registrationUiUrl = registrationUiUrl
            self.settingsUiUrl = settingsUiUrl
            self.showLastUsedMethod = showLastUsedMethod
            self.verificationEnabled = verificationEnabled
            self.verificationUiUrl = verificationUiUrl
            self.contactUrl = contactUrl
            self.logoDarkUrl = logoDarkUrl
            self.logoLightUrl = logoLightUrl
            self.privacyPolicyUrl = privacyPolicyUrl
            self.termsOfServiceUrl = termsOfServiceUrl
        }
    }
}
