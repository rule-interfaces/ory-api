public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnboardingPortalLink: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var value: String
        public var appleMapperUrl: String?
        public var auth0MapperUrl: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customHostnameId: String?
        public var enableScim: Bool?
        public var enableSso: Bool?
        public var facebookMapperUrl: String?
        public var genericOidcMapperUrl: String?
        public var githubMapperUrl: String?
        public var gitlabMapperUrl: String?
        public var googleMapperUrl: String?
        public var microsoftMapperUrl: String?
        public var netidMapperUrl: String?
        public var proxyAcsUrl: String?
        public var proxyOidcRedirectUrl: String?
        public var proxySamlAudienceOverride: String?
        public var proxyScimServerUrl: String?
        public var samlMapperUrl: String?
        public var scimMapperUrl: String?

        public init(
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            value: String,
            appleMapperUrl: String? = nil,
            auth0MapperUrl: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customHostnameId: String? = nil,
            enableScim: Bool? = nil,
            enableSso: Bool? = nil,
            facebookMapperUrl: String? = nil,
            genericOidcMapperUrl: String? = nil,
            githubMapperUrl: String? = nil,
            gitlabMapperUrl: String? = nil,
            googleMapperUrl: String? = nil,
            microsoftMapperUrl: String? = nil,
            netidMapperUrl: String? = nil,
            proxyAcsUrl: String? = nil,
            proxyOidcRedirectUrl: String? = nil,
            proxySamlAudienceOverride: String? = nil,
            proxyScimServerUrl: String? = nil,
            samlMapperUrl: String? = nil,
            scimMapperUrl: String? = nil
        ) {
            self.expiresAt = expiresAt
            self.id = id
            self.organizationId = organizationId
            self.projectId = projectId
            self.value = value
            self.appleMapperUrl = appleMapperUrl
            self.auth0MapperUrl = auth0MapperUrl
            self.createdAt = createdAt
            self.customHostnameId = customHostnameId
            self.enableScim = enableScim
            self.enableSso = enableSso
            self.facebookMapperUrl = facebookMapperUrl
            self.genericOidcMapperUrl = genericOidcMapperUrl
            self.githubMapperUrl = githubMapperUrl
            self.gitlabMapperUrl = gitlabMapperUrl
            self.googleMapperUrl = googleMapperUrl
            self.microsoftMapperUrl = microsoftMapperUrl
            self.netidMapperUrl = netidMapperUrl
            self.proxyAcsUrl = proxyAcsUrl
            self.proxyOidcRedirectUrl = proxyOidcRedirectUrl
            self.proxySamlAudienceOverride = proxySamlAudienceOverride
            self.proxyScimServerUrl = proxyScimServerUrl
            self.samlMapperUrl = samlMapperUrl
            self.scimMapperUrl = scimMapperUrl
        }
    }
}
