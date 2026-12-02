import Foundation

/// Indirizzo predefinito del server: impostato al momento della compilazione (TAVOLA_SERVER).
enum TavolaServer {
    static let defaultAddress: String = {
        let value = Bundle.main.object(forInfoDictionaryKey: "TavolaServerURL") as? String ?? ""
        return value.hasPrefix("http") ? value : "http://localhost:3100"
    }()
}
