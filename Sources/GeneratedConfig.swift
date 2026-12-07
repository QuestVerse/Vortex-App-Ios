import Foundation

enum GeneratedConfig {
    static let encodedHomeURL = "aHR0cHM6Ly92b3J0ZXgtc3RyZWFtLmJhc2U0NC5hcHAv"
    static var homeURL: URL {
        let data = Data(base64Encoded: encodedHomeURL)!
        return URL(dataRepresentation: data, relativeTo: nil)!
    }
}
