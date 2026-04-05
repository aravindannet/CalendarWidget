import AppIntents
import WidgetKit

struct ChangeToPreviousMonthIntent: AppIntent {
    static var title: LocalizedStringResource = "Previous Month"

    func perform() async throws -> some IntentResult {
        let current = SharedDataService.shared.loadMonthOffset()
        SharedDataService.shared.saveMonthOffset(current - 1)
        WidgetCenter.shared.reloadTimelines(ofKind: "CalendarWidgetExtension")
        return .result()
    }
}
