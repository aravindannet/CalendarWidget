import EventKit
import Foundation

@MainActor
final class EventKitService: ObservableObject {
    private let store = EKEventStore()

    @Published var authorizationStatus: EKAuthorizationStatus = .notDetermined

    func requestAccess() async -> Bool {
        if #available(iOS 17.0, *) {
            do {
                let granted = try await store.requestFullAccessToEvents()
                authorizationStatus = granted ? .fullAccess : .denied
                return granted
            } catch {
                authorizationStatus = .denied
                return false
            }
        } else {
            return await withCheckedContinuation { continuation in
                store.requestAccess(to: .event) { granted, _ in
                    continuation.resume(returning: granted)
                }
            }
        }
    }

    func fetchMonthData(for monthOffset: Int) -> MonthData {
        let calendar = Calendar.current
        let today = Date()

        guard let targetMonth = calendar.date(
            byAdding: .month, value: monthOffset, to: today
        ) else { return emptyMonthData(offset: monthOffset) }

        let components = calendar.dateComponents([.year, .month], from: targetMonth)
        guard let firstOfMonth = calendar.date(from: components) else {
            return emptyMonthData(offset: monthOffset)
        }

        let gridStart = startOfWeekContaining(firstOfMonth)
        let gridEnd = calendar.date(byAdding: .day, value: 42, to: gridStart)!

        let predicate = store.predicateForEvents(
            withStart: gridStart,
            end: gridEnd,
            calendars: nil
        )
        let ekEvents = store.events(matching: predicate)

        let events: [CalendarEvent] = ekEvents.map { ek in
            CalendarEvent(
                id: ek.eventIdentifier ?? UUID().uuidString,
                title: ek.title ?? "Untitled",
                startDate: ek.startDate,
                endDate: ek.endDate,
                isAllDay: ek.isAllDay,
                calendarTitle: ek.calendar.title,
                colorHex: colorHex(from: ek.calendar.cgColor)
            )
        }

        let days: [CalendarDay] = (0..<42).map { offset in
            let date = calendar.date(byAdding: .day, value: offset, to: gridStart)!
            let dayEvents = events.filter { event in
                calendar.isDate(date, inSameDayAs: event.startDate) ||
                (event.isAllDay && date >= event.startDate && date < event.endDate)
            }.sorted { $0.startDate < $1.startDate }

            return CalendarDay(
                id: isoDate(date),
                date: date,
                isCurrentMonth: calendar.isDate(date, equalTo: firstOfMonth, toGranularity: .month),
                isToday: calendar.isDateInToday(date),
                events: dayEvents
            )
        }

        return MonthData(
            monthOffset: monthOffset,
            referenceDate: firstOfMonth,
            days: days,
            lastUpdated: Date()
        )
    }

    private func startOfWeekContaining(_ date: Date) -> Date {
        let calendar = Calendar.current
        let weekday = calendar.component(.weekday, from: date)
        let daysToSubtract = weekday - calendar.firstWeekday
        return calendar.date(byAdding: .day, value: -((daysToSubtract + 7) % 7), to: date)!
    }

    private func isoDate(_ date: Date) -> String {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        return f.string(from: date)
    }

    private func colorHex(from cgColor: CGColor?) -> String {
        guard let cgColor,
              let components = cgColor.components,
              components.count >= 3 else { return "#888888" }
        let r = Int(components[0] * 255)
        let g = Int(components[1] * 255)
        let b = Int(components[2] * 255)
        return String(format: "#%02X%02X%02X", r, g, b)
    }

    private func emptyMonthData(offset: Int) -> MonthData {
        MonthData(monthOffset: offset, referenceDate: Date(), days: [], lastUpdated: Date())
    }
}
