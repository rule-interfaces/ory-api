public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityWithCredentials: Hashable, Sendable, JSON.Coded {
        public var lookupSecret: Ory.AdminIdentityImportCredentialsLookupSecret?
        public var oidc: Ory.IdentityWithCredentialsOidc?
        public var passkey: Ory.IdentityWithCredentialsPasskey?
        public var password: Ory.IdentityWithCredentialsPassword?
        public var saml: Ory.IdentityWithCredentialsSaml?
        public var totp: Ory.IdentityWithCredentialsTotp?
        public var webauthn: Ory.IdentityWithCredentialsWebAuthn?

        public init(
            lookupSecret: Ory.AdminIdentityImportCredentialsLookupSecret? = nil,
            oidc: Ory.IdentityWithCredentialsOidc? = nil,
            passkey: Ory.IdentityWithCredentialsPasskey? = nil,
            password: Ory.IdentityWithCredentialsPassword? = nil,
            saml: Ory.IdentityWithCredentialsSaml? = nil,
            totp: Ory.IdentityWithCredentialsTotp? = nil,
            webauthn: Ory.IdentityWithCredentialsWebAuthn? = nil
        ) {
            self.lookupSecret = lookupSecret
            self.oidc = oidc
            self.passkey = passkey
            self.password = password
            self.saml = saml
            self.totp = totp
            self.webauthn = webauthn
        }
    }
}
