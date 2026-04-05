import SwiftUI
import WidgetKit

@MainActor
final class CalendarViewModel: ObservableObject {
    @Published var currentMonthOffset: Int = 0
    @Published var monthData: MonthData?
    @Published var isLoading = false

    private let eventKitService = EventKitService()
    private let sharedData = SharedDataService.shared

    func loadCurrentMonth() async {
        isLoading = true
        let data = eventKitService.fetchMonthData(for: currentMonthOffset)
        monthData = data
        sharedData.save(monthData: data)
        sharedData.saveMonthOffset(currentMonthOffset)
        WidgetCenter.shared.reloadTimelines(ofKind: "CalendarWidgetExtension")
        isLoading = false
    }

    func navigateMonth(by delta: Int) {
        currentMonthOffset += delta
        Task { await loadCurrentMonth() }
    }
}
