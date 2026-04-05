import SwiftUI

struct DayCellView: View {
    let day: CalendarDay
    private let maxVisiblePills = 3

    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            Text("\(Calendar.current.component(.day, from: day.date))")
                .font(day.isToday ? DesignTokens.Typography.dayNumberBold : DesignTokens.Typography.dayNumber)
                .foregroundColor(dayNumberColor)
                .frame(maxWidth: .infinity, alignment: .center)

            ForEach(day.events.prefix(maxVisiblePills)) { event in
                EventPillView(event: event)
            }

            let overflow = day.events.count - maxVisiblePills
            if overflow > 0 {
                Text("+\(overflow) more")
                    .font(DesignTokens.Typography.overflowMore)
                    .foregroundColor(Color(DesignTokens.Colors.textTertiary))
                    .padding(.horizontal, DesignTokens.Spacing.pillHorizontalPad)
            }

            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, minHeight: 80, alignment: .topLeading)
        .padding(DesignTokens.Spacing.cellPadding)
        .background(
            RoundedRectangle(cornerRadius: DesignTokens.Spacing.dayCornerRadius)
                .fill(day.isToday
                    ? Color(DesignTokens.Colors.accentMuted)
                    : Color.clear)
                .strokeBorder(day.isToday
                    ? Color(DesignTokens.Colors.accent).opacity(0.5)
                    : Color.clear,
                    lineWidth: 1)
        )
    }

    private var dayNumberColor: Color {
        if day.isToday { return Color(DesignTokens.Colors.accent) }
        if !day.isCurrentMonth { return Color(DesignTokens.Colors.textDisabled) }
        return Color(DesignTokens.Colors.textPrimary)
    }
}
