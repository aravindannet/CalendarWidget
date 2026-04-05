import WidgetKit
import SwiftUI

struct CalendarEntry: TimelineEntry {
    let date: Date
    let monthData: MonthData?
    let monthOffset: Int
}

struct CalendarTimelineProvider: TimelineProvider {
    typealias Entry = CalendarEntry

    func placeholder(in context: Context) -> CalendarEntry {
        CalendarEntry(date: Date(), monthData: nil, monthOffset: 0)
    }

    func getSnapshot(in context: Context, completion: @escaping (CalendarEntry) -> Void) {
        let offset = SharedDataService.shared.loadMonthOffset()
        let data = SharedDataService.shared.load()
        completion(CalendarEntry(date: Date(), monthData: data, monthOffset: offset))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<CalendarEntry>) -> Void) {
        let offset = SharedDataService.shared.loadMonthOffset()
        let cachedData = SharedDataService.shared.load()

        let entry = CalendarEntry(date: Date(), monthData: cachedData, monthOffset: offset)

        let refreshDate = Calendar.current.date(byAdding: .hour, value: 1, to: Date())!
        let timeline = Timeline(entries: [entry], policy: .after(refreshDate))
        completion(timeline)
    }
}
