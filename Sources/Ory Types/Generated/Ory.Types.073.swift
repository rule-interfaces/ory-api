public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcUserInfo: Hashable, Sendable, JSON.Coded {
        public var acr: String?
        public var amr: [String]?
        public var aud: [String]?
        public var authTime: Int64?
        public var birthdate: String?
        public var email: String?
        public var emailVerified: Bool?
        public var familyName: String?
        public var gender: String?
        public var givenName: String?
        public var iat: Int64?
        public var iss: String?
        public var locale: String?
        public var middleName: String?
        public var name: String?
        public var nickname: String?
        public var phoneNumber: String?
        public var phoneNumberVerified: Bool?
        public var picture: String?
        public var preferredUsername: String?
        public var profile: String?
        public var rat: Int64?
        public var sub: String?
        public var updatedAt: Int64?
        public var website: String?
        public var zoneinfo: String?

        public init(
            acr: String? = nil,
            amr: [String]? = nil,
            aud: [String]? = nil,
            authTime: Int64? = nil,
            birthdate: String? = nil,
            email: String? = nil,
            emailVerified: Bool? = nil,
            familyName: String? = nil,
            gender: String? = nil,
            givenName: String? = nil,
            iat: Int64? = nil,
            iss: String? = nil,
            locale: String? = nil,
            middleName: String? = nil,
            name: String? = nil,
            nickname: String? = nil,
            phoneNumber: String? = nil,
            phoneNumberVerified: Bool? = nil,
            picture: String? = nil,
            preferredUsername: String? = nil,
            profile: String? = nil,
            rat: Int64? = nil,
            sub: String? = nil,
            updatedAt: Int64? = nil,
            website: String? = nil,
            zoneinfo: String? = nil
        ) {
            self.acr = acr
            self.amr = amr
            self.aud = aud
            self.authTime = authTime
            self.birthdate = birthdate
            self.email = email
            self.emailVerified = emailVerified
            self.familyName = familyName
            self.gender = gender
            self.givenName = givenName
            self.iat = iat
            self.iss = iss
            self.locale = locale
            self.middleName = middleName
            self.name = name
            self.nickname = nickname
            self.phoneNumber = phoneNumber
            self.phoneNumberVerified = phoneNumberVerified
            self.picture = picture
            self.preferredUsername = preferredUsername
            self.profile = profile
            self.rat = rat
            self.sub = sub
            self.updatedAt = updatedAt
            self.website = website
            self.zoneinfo = zoneinfo
        }
    }
}
