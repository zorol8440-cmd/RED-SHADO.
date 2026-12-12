import Foundation

enum GameProfile: String, CaseIterable, Identifiable {
    case freeFire = "FREE FIRE"
    case oxide = "OXIDE"

    var id: String { rawValue }

    var subtitle: String {
        switch self {
        case .freeFire: return "Battle Royale"
        case .oxide: return "Survival"
        }
    }

    var symbol: String {
        switch self {
        case .freeFire: return "scope"
        case .oxide: return "mountain.2"
        }
    }
}
