import SwiftUI

struct WidgetMonthGridView: View {
    let days: [CalendarDay]

    private let columns = Array(
        repeating: GridItem(.flexible(), spacing: 2),
        count: 7
    )
    private let daySymbols = Calendar.current.veryShortWeekdaySymbols

    var body: some View {
        VStack(spacing: 2) {
            LazyVGrid(columns: columns, spacing: 2) {
                ForEach(daySymbols, id: \.self) { symbol in
                    Text(symbol)
                        .font(DesignTokens.Typography.widgetWeekday)
                        .foregroundColor(.white.opacity(0.4))
                        .frame(maxWidth: .infinity)
                }
            }

            LazyVGrid(columns: columns, spacing: 2) {
                ForEach(days) { day in
                    WidgetDayCellView(day: day)
                }
            }
        }
    }
}
