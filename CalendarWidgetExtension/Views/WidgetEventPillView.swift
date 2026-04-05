import SwiftUI

struct WidgetEventPillView: View {
    let event: CalendarEvent

    var body: some View {
        Text(event.title)
            .font(DesignTokens.Typography.widgetEventTitle)
            .lineLimit(1)
            .truncationMode(.tail)
            .padding(.horizontal, 3)
            .padding(.vertical, 1)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 2)
                    .fill(Color(hex: event.colorHex).opacity(0.85))
            )
            .foregroundColor(.white)
    }
}
