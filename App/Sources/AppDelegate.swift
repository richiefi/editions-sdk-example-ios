import RichieEditionsSDK
import UIKit

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?
    private var appCoordinator: AppCoordinator?

    func applicationDidFinishLaunching(_: UIApplication) {
        let window = UIWindow()
        self.window = window
        // The coordinator creates `Editions` in each launch, also when the system launches the app in the
        // background at the end of a background download. The SDK needs this to complete the download.
        self.appCoordinator = AppCoordinator(window: window)
    }

    // The system calls this method when the transfers of a background URL session end while the app is
    // suspended or terminated. The SDK needs the call to complete its background downloads.
    func application(
        _: UIApplication,
        handleEventsForBackgroundURLSession identifier: String,
        completionHandler: @escaping () -> Void
    ) {
        let isRichieSession = Richie.shared.handleEventsForBackgroundURLSession(
            identifier: identifier,
            completionHandler: completionHandler
        )

        if !isRichieSession {
            // The session does not belong to the SDK, and the SDK does not call the completion handler.
            // An app that has its own background URL sessions handles them here.
            completionHandler()
        }
    }
}
