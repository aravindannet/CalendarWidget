import SwiftUI

struct EventPillView: View {
    let event: CalendarEvent

    var body: some View {
        HStack(spacing: 4) {
            Circle()
                .fill(Color(hex: event.colorHex))
                .frame(width: 4, height: 4)

            Text(event.title)
                .font(DesignTokens.Typography.eventTitle)
                .lineLimit(1)
                .truncationMode(.tail)

            Spacer(minLength: 0)
        }
        .padding(.horizontal, DesignTokens.Spacing.pillHorizontalPad)
        .padding(.vertical, 4)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: DesignTokens.Spacing.pillCornerRadius)
                .fill(Color(hex: event.colorHex).opacity(0.15))
        )
        .foregroundColor(.white.opacity(0.9))
    }
}
