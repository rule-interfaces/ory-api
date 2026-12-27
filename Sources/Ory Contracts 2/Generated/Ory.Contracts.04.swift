public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Ory_Types

extension OryContracts2.Projects.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OnboardingPortalLinks: OnboardingPortalLinks.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, organizationId: String) async throws(Ory.Failure) -> Ory.OrganizationOnboardingPortalLinksResponse
            func create(
                projectId: String,
                organizationId: String,
                _ request: OryContracts2.Projects.Organizations.OnboardingPortalLinks.Request.Create
            ) async throws(Ory.Failure) -> Ory.OnboardingPortalLink
            func update(
                projectId: String,
                organizationId: String,
                onboardingPortalLinkId: String,
                _ request: OryContracts2.Projects.Organizations.OnboardingPortalLinks.Request.Update
            ) async throws(Ory.Failure) -> Ory.OnboardingPortalLink
            func delete(projectId: String, organizationId: String, onboardingPortalLinkId: String) async throws(Ory.Failure)
        }
    }
}

extension OryContracts2.Projects.Organizations.OnboardingPortalLinks: HTTP.Interface {}

extension OryContracts2.Projects.Organizations.OnboardingPortalLinks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "projects"
        \.projectId
        "organizations"
        \.organizationId
        "onboarding-portal-links"
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Organizations.OnboardingPortalLinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "projects"
        \.projectId
        "organizations"
        \.organizationId
        "onboarding-portal-links"
        HTTP.Body.json(OryContracts2.Projects.Organizations.OnboardingPortalLinks.Request.Create.self)
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Organizations.OnboardingPortalLinks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "projects"
        \.projectId
        "organizations"
        \.organizationId
        "onboarding-portal-links"
        \.onboardingPortalLinkId
        HTTP.Body.json(OryContracts2.Projects.Organizations.OnboardingPortalLinks.Request.Update.self)
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Organizations.OnboardingPortalLinks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "projects"
        \.projectId
        "organizations"
        \.organizationId
        "onboarding-portal-links"
        \.onboardingPortalLinkId
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Organizations.OnboardingPortalLinks {
    public enum Request {}
}

extension OryContracts2.Projects.Organizations.OnboardingPortalLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enableScim: Bool
        public var enableSso: Bool
        public var appleMapperUrl: String?
        public var auth0MapperUrl: String?
        public var customHostnameId: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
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
            enableScim: Bool,
            enableSso: Bool,
            appleMapperUrl: String? = nil,
            auth0MapperUrl: String? = nil,
            customHostnameId: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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
            self.enableScim = enableScim
            self.enableSso = enableSso
            self.appleMapperUrl = appleMapperUrl
            self.auth0MapperUrl = auth0MapperUrl
            self.customHostnameId = customHostnameId
            self.expiresAt = expiresAt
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

extension OryContracts2.Projects.Organizations.OnboardingPortalLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enableScim: Bool
        public var enableSso: Bool
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(enableScim: Bool, enableSso: Bool, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.enableScim = enableScim
            self.enableSso = enableSso
            self.expiresAt = expiresAt
        }
    }
}
