import EventKit
import SwiftUI

@MainActor
final class PermissionViewModel: ObservableObject {
    @Published var status: EKAuthorizationStatus = .notDetermined

    private let eventKitService = EventKitService()

    func checkStatus() async {
        let currentStatus = EKEventStore.authorizationStatus(for: .event)
        status = currentStatus
    }

    func requestAccess() async {
        let granted = await eventKitService.requestAccess()
        status = granted ? .fullAccess : .denied
    }
}
