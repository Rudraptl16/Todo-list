import SwiftUI

enum TodoCategory: String, CaseIterable, Codable, Identifiable {

    case work = "Work"
    case personal = "Personal"
    case study = "Study"
    case health = "Health"
    case shopping = "Shopping"
    case coding = "Coding"

    var id: String {
        rawValue
    }

    var icon: String {
        switch self {
        case .work:
            return "briefcase.fill"

        case .personal:
            return "person.fill"

        case .study:
            return "book.fill"

        case .health:
            return "heart.fill"

        case .shopping:
            return "cart.fill"

        case .coding:
            return "chevron.left.forwardslash.chevron.right"
        }
    }

    var color: Color {
        switch self {
        case .work:
            return .blue

        case .personal:
            return .purple

        case .study:
            return .orange

        case .health:
            return .red

        case .shopping:
            return .green

        case .coding:
            return .indigo
        }
    }
}
