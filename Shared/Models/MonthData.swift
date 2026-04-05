import Foundation

struct MonthData: Codable {
    let monthOffset: Int
    let referenceDate: Date
    let days: [CalendarDay]
    let lastUpdated: Date
}
