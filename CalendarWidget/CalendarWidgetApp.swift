import SwiftUI

@main
struct CalendarWidgetApp: App {
    @StateObject private var permissionVM = PermissionViewModel()

    var body: some Scene {
        WindowGroup {
            Group {
                switch permissionVM.status {
                case .notDetermined, .restricted:
                    PermissionView()
                        .environmentObject(permissionVM)
                case .denied:
                    SettingsDeniedView()
                case .authorized, .fullAccess, .writeOnly:
                    ContentView()
                @unknown default:
                    PermissionView()
                        .environmentObject(permissionVM)
                }
            }
            .task { await permissionVM.checkStatus() }
        }
    }
}
