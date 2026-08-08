import SwiftUI

enum TodoPriority: String, CaseIterable, Codable, Identifiable {

    case low = "Low"
    case medium = "Medium"
    case high = "High"
    case urgent = "Urgent"

    var id: String {
        rawValue
    }

    var icon: String {
        switch self {
        case .low:
            return "arrow.down"

        case .medium:
            return "minus"

        case .high:
            return "arrow.up"

        case .urgent:
            return "exclamationmark.3"
        }
    }

    var color: Color {
        switch self {
        case .low:
            return .green

        case .medium:
            return .orange

        case .high:
            return .red

        case .urgent:
            return .purple
        }
    }
}
