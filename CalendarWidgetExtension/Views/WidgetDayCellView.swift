import SwiftUI

struct WidgetDayCellView: View {
    let day: CalendarDay
    private let maxVisiblePills = 2

    var body: some View {
        VStack(alignment: .leading, spacing: 1) {
            Text("\(Calendar.current.component(.day, from: day.date))")
                .font(DesignTokens.Typography.widgetDayNumber)
                .foregroundColor(dayNumberColor)
                .frame(maxWidth: .infinity, alignment: .center)

            ForEach(day.events.prefix(maxVisiblePills)) { event in
                WidgetEventPillView(event: event)
            }

            let overflow = day.events.count - maxVisiblePills
            if overflow > 0 {
                Text("+\(overflow)")
                    .font(DesignTokens.Typography.widgetOverflow)
                    .foregroundColor(.white.opacity(0.5))
                    .padding(.leading, 2)
            }
        }
        .frame(maxWidth: .infinity, minHeight: 44, alignment: .top)
        .padding(2)
        .background(
            RoundedRectangle(cornerRadius: 4)
                .fill(day.isToday
                    ? Color.white.opacity(0.12)
                    : Color.clear)
        )
    }

    private var dayNumberColor: Color {
        if day.isToday { return Color(DesignTokens.Colors.accent) }
        if !day.isCurrentMonth { return .white.opacity(0.2) }
        return .white.opacity(0.85)
    }
}
