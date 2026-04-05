import Foundation

final class SharedDataService {
    static let shared = SharedDataService()

    private let appGroupID = "group.com.yourname.CalendarWidget"
    private let dataKey = "cachedMonthData"

    private var defaults: UserDefaults? {
        UserDefaults(suiteName: appGroupID)
    }

    func save(monthData: MonthData) {
        guard let defaults else { return }
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        guard let data = try? encoder.encode(monthData) else { return }
        defaults.set(data, forKey: dataKey)
    }

    func load() -> MonthData? {
        guard let defaults,
              let data = defaults.data(forKey: dataKey) else { return nil }
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try? decoder.decode(MonthData.self, from: data)
    }

    func saveMonthOffset(_ offset: Int) {
        defaults?.set(offset, forKey: "currentMonthOffset")
    }

    func loadMonthOffset() -> Int {
        defaults?.integer(forKey: "currentMonthOffset") ?? 0
    }
}
