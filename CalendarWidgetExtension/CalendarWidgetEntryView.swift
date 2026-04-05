import SwiftUI
import WidgetKit

struct CalendarWidgetEntryView: View {
    var entry: CalendarEntry
    @Environment(\.widgetFamily) var family

    var body: some View {
        ZStack {
            Color(DesignTokens.Colors.background)

            VStack(spacing: 0) {
                widgetHeader
                Divider()
                    .background(Color.white.opacity(0.1))
                    .padding(.vertical, 4)
                if let days = entry.monthData?.days, !days.isEmpty {
                    WidgetMonthGridView(days: days)
                } else {
                    VStack {
                        Spacer()
                        Text("Open the app\nto load events")
                            .font(DesignTokens.Typography.widgetWeekday)
                            .foregroundColor(.white.opacity(0.3))
                            .multilineTextAlignment(.center)
                        Spacer()
                    }
                }
            }
            .padding(12)
        }
        .containerBackground(Color(DesignTokens.Colors.background), for: .widget)
    }

    private var widgetHeader: some View {
        HStack {
            Button(intent: ChangeToPreviousMonthIntent()) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.white.opacity(0.7))
            }
            .buttonStyle(.plain)

            Spacer()

            Text(monthYearString)
                .font(DesignTokens.Typography.widgetMonthTitle)
                .foregroundColor(.white)

            Spacer()

            Button(intent: ChangeToNextMonthIntent()) {
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.white.opacity(0.7))
            }
            .buttonStyle(.plain)
        }
        .padding(.bottom, 6)
    }

    private var monthYearString: String {
        guard let data = entry.monthData else { return "" }
        return data.referenceDate.monthYearString()
    }
}
