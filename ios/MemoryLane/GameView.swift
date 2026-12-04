import SwiftUI
import WebKit

/// Shows the bundled Memory Lane page. The game files ship inside the app, so it plays offline.
struct GameView: UIViewRepresentable {
    func makeCoordinator() -> Bridge { Bridge() }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .default()          // keeps saved progress between launches
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        config.userContentController.add(context.coordinator, name: "lane")

        let web = WKWebView(frame: .zero, configuration: config)
        web.navigationDelegate = context.coordinator
        web.isOpaque = false
        web.backgroundColor = .clear
        web.scrollView.backgroundColor = .clear
        web.scrollView.contentInsetAdjustmentBehavior = .never   // the page handles the notch itself
        web.allowsBackForwardNavigationGestures = true
        context.coordinator.web = web
        context.coordinator.applyTextSize()

        if let page = Bundle.main.url(forResource: "memory-lane", withExtension: "html") {
            web.loadFileURL(page, allowingReadAccessTo: page.deletingLastPathComponent())
        }
        return web
    }

    func updateUIView(_ web: WKWebView, context: Context) {}
}

/// Receives messages from the page (reminders, haptics) and keeps links tidy.
final class Bridge: NSObject, WKScriptMessageHandler, WKNavigationDelegate {
    weak var web: WKWebView?

    override init() {
        super.init()
        NotificationCenter.default.addObserver(self, selector: #selector(applyTextSize),
                                               name: UIContentSizeCategory.didChangeNotification, object: nil)
    }

    /// Follows the iPhone's own Text Size setting (Settings > Display & Brightness > Text Size).
    @objc func applyTextSize() {
        let scale: CGFloat
        switch UIApplication.shared.preferredContentSizeCategory {
        case .extraSmall, .small, .medium, .large: scale = 1.0
        case .extraLarge: scale = 1.08
        case .extraExtraLarge: scale = 1.15
        case .extraExtraExtraLarge: scale = 1.2
        default: scale = 1.25   // accessibility sizes; the page is already large, so cap it here
        }
        web?.pageZoom = scale
    }

    func userContentController(_ controller: WKUserContentController, didReceive message: WKScriptMessage) {
        guard let body = message.body as? [String: Any], let type = body["type"] as? String else { return }
        switch type {
        case "haptic":
            Haptics.play(body["kind"] as? String ?? "light")
        case "reminder":
            let hour = body["hour"] as? Int
            let doneToday = body["doneToday"] as? Bool ?? false
            Reminders.schedule(hour: hour, doneToday: doneToday) { [weak self] denied in
                if denied { self?.web?.evaluateJavaScript("window.laneReminderDenied && laneReminderDenied()") }
            }
        default:
            break
        }
    }

    /// Pages inside the app stay in the app; any web link opens in Safari.
    func webView(_ webView: WKWebView, decidePolicyFor action: WKNavigationAction,
                 decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        if let url = action.request.url, action.navigationType == .linkActivated,
           url.scheme == "http" || url.scheme == "https" {
            UIApplication.shared.open(url)
            decisionHandler(.cancel)
            return
        }
        decisionHandler(.allow)
    }
}

enum Haptics {
    static func play(_ kind: String) {
        switch kind {
        case "success": UINotificationFeedbackGenerator().notificationOccurred(.success)
        case "soft": UIImpactFeedbackGenerator(style: .soft).impactOccurred()
        default: UIImpactFeedbackGenerator(style: .light).impactOccurred()
        }
    }
}
