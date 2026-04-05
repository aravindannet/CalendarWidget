import WidgetKit
import SwiftUI

@main
struct CalendarWidgetBundle: WidgetBundle {
    var body: some Widget {
        CalendarMainWidget()
    }
}

struct CalendarMainWidget: Widget {
    let kind = "CalendarWidgetExtension"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: CalendarTimelineProvider()) { entry in
            CalendarWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Calendar")
        .description("Your month at a glance.")
        .supportedFamilies([.systemLarge])
        .contentMarginsDisabled()
    }
}
