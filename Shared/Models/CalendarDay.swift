import Foundation

struct CalendarDay: Codable, Identifiable {
    let id: String
    let date: Date
    let isCurrentMonth: Bool
    let isToday: Bool
    var events: [CalendarEvent]
}
