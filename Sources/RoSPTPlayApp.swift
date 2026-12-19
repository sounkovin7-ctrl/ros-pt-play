import SwiftUI
import WebKit

struct GameView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        let web = WKWebView(frame: .zero, configuration: configuration)
        web.scrollView.isScrollEnabled = false
        web.scrollView.bounces = false
        web.isOpaque = false
        web.backgroundColor = UIColor(red: 16/255, green: 24/255, blue: 32/255, alpha: 1)
        if let url = Bundle.main.url(forResource: "index", withExtension: "html", subdirectory: "Game") {
            web.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        } else {
            web.loadHTMLString("<html><body style='background:#101820;color:white;font:20px -apple-system;text-align:center;padding:40px'>RoS PT PLAY\nGame files missing.</body></html>", baseURL: nil)
        }
        return web
    }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}

@main
struct RoSPTPlayApp: App {
    var body: some Scene {
        WindowGroup { GameView().ignoresSafeArea() }
    }
}
