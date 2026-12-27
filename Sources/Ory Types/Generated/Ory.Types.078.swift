public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListImportedApiKeysResponse: Hashable, Sendable, JSON.Coded {
        public var importedApiKeys: [Ory.ImportedApiKey]?
        public var nextPageToken: String?

        public init(importedApiKeys: [Ory.ImportedApiKey]? = nil, nextPageToken: String? = nil) {
            self.importedApiKeys = importedApiKeys
            self.nextPageToken = nextPageToken
        }
    }
}
