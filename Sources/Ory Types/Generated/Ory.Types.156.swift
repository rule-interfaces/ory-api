public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchCreateImportedApiKeysResult: Hashable, Sendable, JSON.Coded {
        public var errorCode: Ory.BatchCreateImportedApiKeysResult.ErrorCode?
        public var errorMessage: String?
        public var importedApiKey: Ory.ImportedApiKey?
        public var index: Int32?

        public init(errorCode: Ory.BatchCreateImportedApiKeysResult.ErrorCode? = nil, errorMessage: String? = nil, importedApiKey: Ory.ImportedApiKey? = nil, index: Int32? = nil) {
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.importedApiKey = importedApiKey
            self.index = index
        }
    }
}

extension Ory.BatchCreateImportedApiKeysResult.ErrorCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BATCH_CREATE_IMPORTED_API_KEYS_ERROR_UNSPECIFIED": .batchCreateImportedApiKeysErrorUnspecified
            case "BATCH_CREATE_IMPORTED_API_KEYS_ERROR_INVALID_ARGUMENT": .batchCreateImportedApiKeysErrorInvalidArgument
            case "BATCH_CREATE_IMPORTED_API_KEYS_ERROR_ALREADY_EXISTS": .batchCreateImportedApiKeysErrorAlreadyExists
            case "BATCH_CREATE_IMPORTED_API_KEYS_ERROR_FAILED_PRECONDITION": .batchCreateImportedApiKeysErrorFailedPrecondition
            case "BATCH_CREATE_IMPORTED_API_KEYS_ERROR_INTERNAL": .batchCreateImportedApiKeysErrorInternal
            case "BATCH_CREATE_IMPORTED_API_KEYS_ERROR_RESOURCE_EXHAUSTED": .batchCreateImportedApiKeysErrorResourceExhausted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .batchCreateImportedApiKeysErrorUnspecified: "BATCH_CREATE_IMPORTED_API_KEYS_ERROR_UNSPECIFIED"
        case .batchCreateImportedApiKeysErrorInvalidArgument: "BATCH_CREATE_IMPORTED_API_KEYS_ERROR_INVALID_ARGUMENT"
        case .batchCreateImportedApiKeysErrorAlreadyExists: "BATCH_CREATE_IMPORTED_API_KEYS_ERROR_ALREADY_EXISTS"
        case .batchCreateImportedApiKeysErrorFailedPrecondition: "BATCH_CREATE_IMPORTED_API_KEYS_ERROR_FAILED_PRECONDITION"
        case .batchCreateImportedApiKeysErrorInternal: "BATCH_CREATE_IMPORTED_API_KEYS_ERROR_INTERNAL"
        case .batchCreateImportedApiKeysErrorResourceExhausted: "BATCH_CREATE_IMPORTED_API_KEYS_ERROR_RESOURCE_EXHAUSTED"
        case .other(let value): value
        }
    }
}

extension Ory.BatchCreateImportedApiKeysResult {
    public enum ErrorCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case batchCreateImportedApiKeysErrorUnspecified
        case batchCreateImportedApiKeysErrorInvalidArgument
        case batchCreateImportedApiKeysErrorAlreadyExists
        case batchCreateImportedApiKeysErrorFailedPrecondition
        case batchCreateImportedApiKeysErrorInternal
        case batchCreateImportedApiKeysErrorResourceExhausted
        case other(String)
    }
}
