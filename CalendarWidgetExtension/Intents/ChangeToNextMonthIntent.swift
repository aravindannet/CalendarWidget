import AppIntents
import WidgetKit

struct ChangeToNextMonthIntent: AppIntent {
    static var title: LocalizedStringResource = "Next Month"

    func perform() async throws -> some IntentResult {
        let current = SharedDataService.shared.loadMonthOffset()
        SharedDataService.shared.saveMonthOffset(current + 1)
        WidgetCenter.shared.reloadTimelines(ofKind: "CalendarWidgetExtension")
        return .result()
    }
}
