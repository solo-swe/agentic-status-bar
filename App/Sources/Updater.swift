import Foundation
import Sparkle

/// Updates through Sparkle, from the appcast attached to the latest GitHub release.
@MainActor
final class Updater {
    private let controller: SPUStandardUpdaterController
    /// Whether this build updates at all (`canUpdate`); false in local builds, so Sparkle never starts.
    let isEnabled: Bool

    init(bundle: Bundle = .main) {
        isEnabled = Self.canUpdate(bundle.infoDictionary ?? [:])
        controller = SPUStandardUpdaterController(
            startingUpdater: isEnabled, updaterDelegate: nil, userDriverDelegate: nil)
    }

    /// The line Settings shows under the update controls; nil when the build updates.
    static func disabledNote(isEnabled: Bool) -> String? {
        isEnabled ? nil : "Updates are off in local builds. Install a release to get updates."
    }

    /// Whether this build can update itself: it needs the feed and the public key that release builds carry.
    /// Unit tests host the app, and stay quiet.
    static func canUpdate(_ info: [String: Any], environment: [String: String] = ProcessInfo.processInfo.environment) -> Bool {
        guard environment["XCTestConfigurationFilePath"] == nil else { return false }
        let key = info["SUPublicEDKey"] as? String ?? ""
        let feed = info["SUFeedURL"] as? String ?? ""
        return !key.isEmpty && !feed.isEmpty
    }

    /// False in builds that don't update (`isEnabled`) and while a check is running.
    var canCheck: Bool { isEnabled && controller.updater.canCheckForUpdates }

    var automaticallyChecks: Bool {
        get { controller.updater.automaticallyChecksForUpdates }
        set { controller.updater.automaticallyChecksForUpdates = newValue }
    }

    func checkForUpdates() {
        controller.checkForUpdates(nil)
    }
}
