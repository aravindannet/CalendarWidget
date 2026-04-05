import SwiftUI

enum DesignTokens {

    enum Colors {
        static let background    = UIColor(red: 0.07, green: 0.07, blue: 0.09, alpha: 1)
        static let surfaceCard   = UIColor(red: 0.12, green: 0.12, blue: 0.16, alpha: 1)
        static let surfaceHover  = UIColor(white: 1, alpha: 0.08)

        static let textPrimary   = UIColor.white
        static let textSecondary = UIColor(white: 1, alpha: 0.55)
        static let textTertiary  = UIColor(white: 1, alpha: 0.25)
        static let textDisabled  = UIColor(white: 1, alpha: 0.15)

        static let accent        = UIColor(red: 1.0, green: 0.38, blue: 0.33, alpha: 1)
        static let accentMuted   = UIColor(red: 1.0, green: 0.38, blue: 0.33, alpha: 0.2)

        static let divider       = UIColor(white: 1, alpha: 0.1)
    }

    enum Typography {
        static let monthTitle    = Font.system(size: 22, weight: .semibold, design: .rounded)
        static let weekdayHeader = Font.system(size: 11, weight: .medium, design: .rounded)
        static let dayNumber     = Font.system(size: 15, weight: .regular, design: .rounded)
        static let dayNumberBold = Font.system(size: 15, weight: .bold,    design: .rounded)
        static let eventTitle    = Font.system(size: 11, weight: .medium,  design: .rounded)
        static let overflowMore  = Font.system(size: 10, weight: .regular, design: .rounded)

        static let widgetMonthTitle = Font.system(size: 14, weight: .semibold, design: .rounded)
        static let widgetWeekday    = Font.system(size: 9,  weight: .medium,   design: .rounded)
        static let widgetDayNumber  = Font.system(size: 11, weight: .regular,  design: .rounded)
        static let widgetEventTitle = Font.system(size: 8,  weight: .medium,   design: .rounded)
        static let widgetOverflow   = Font.system(size: 8,  weight: .regular,  design: .rounded)
    }

    enum Spacing {
        static let screenPadding: CGFloat  = 16
        static let cellPadding: CGFloat    = 4
        static let cellGap: CGFloat        = 2
        static let pillHeight: CGFloat     = 14
        static let pillHorizontalPad: CGFloat = 4
        static let pillCornerRadius: CGFloat  = 3
        static let dayCornerRadius: CGFloat   = 6
        static let sectionGap: CGFloat     = 12
    }

    enum Animation {
        static let monthTransition = SwiftUI.Animation.spring(response: 0.35, dampingFraction: 0.82)
        static let pillAppear = SwiftUI.Animation.easeOut(duration: 0.18)
        static let headerFade = SwiftUI.Animation.easeInOut(duration: 0.22)
    }
}
