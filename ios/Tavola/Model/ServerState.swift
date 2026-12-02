import Foundation

/// Stato del server (condiviso con il palco, le telefonate e i chatbot).
struct ServerState: Decodable {
    let events: [ServerEvent]
    let bookings: [ServerBooking]
    let quiz: ServerQuiz
    let points: Int
    let donated: Int
    let neighborhoods: [String: Int]
    let goal: ServerGoal
    let proposals: [Proposal]?
}

struct ServerEvent: Decodable {
    let id: String
    let kind: String
    let title: String
    let date: String
    let place: String
    let host: String
    let seats: Int
    let taken: Int
    let breakfast: String?
    let requirement: String
    let note: String?
    let welcomesHosts: Bool
    let photo: String
    let lat: Double?
    let lon: Double?
}

struct ServerBooking: Decodable {
    let id: String
    let eventId: String
    let code: String
    let companions: [String]
    let role: String
    let via: String
    let status: String?
    let slot: String?
    let room: String?
}

struct ServerQuiz: Decodable {
    let age: [String: Int]
    let neighborhood: [String: Int]
}

struct ServerGoal: Decodable {
    let current: Double
}
