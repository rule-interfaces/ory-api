public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginFlowTestDebugPayload: Hashable, Sendable, JSON.Coded {
        public var error: Ory.LoginFlowTestStepError?
        public var idTokenClaims: JSON?
        public var jsonnetInput: JSON?
        public var jsonnetMapperUrl: String?
        public var jsonnetOutput: JSON?
        public var jsonnetStderr: String?
        public var missingRequiredTraits: [String]?
        public var schemaValidationErrors: [Ory.LoginFlowTestSchemaValidationError]?
        public var userinfo: JSON?

        public init(
            error: Ory.LoginFlowTestStepError? = nil,
            idTokenClaims: JSON? = nil,
            jsonnetInput: JSON? = nil,
            jsonnetMapperUrl: String? = nil,
            jsonnetOutput: JSON? = nil,
            jsonnetStderr: String? = nil,
            missingRequiredTraits: [String]? = nil,
            schemaValidationErrors: [Ory.LoginFlowTestSchemaValidationError]? = nil,
            userinfo: JSON? = nil
        ) {
            self.error = error
            self.idTokenClaims = idTokenClaims
            self.jsonnetInput = jsonnetInput
            self.jsonnetMapperUrl = jsonnetMapperUrl
            self.jsonnetOutput = jsonnetOutput
            self.jsonnetStderr = jsonnetStderr
            self.missingRequiredTraits = missingRequiredTraits
            self.schemaValidationErrors = schemaValidationErrors
            self.userinfo = userinfo
        }
    }
}
