import SwiftUI
import WebKit

struct GameView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let web = WKWebView(frame: .zero)
        web.scrollView.isScrollEnabled = false
        web.isOpaque = false
        web.backgroundColor = UIColor(red: 16/255, green: 24/255, blue: 32/255, alpha: 1)
        if let url = URL(string: "https://sounkovin7-ctrl.github.io/ros-pt-play/") {
            web.load(URLRequest(url: url))
        }
        return web
    }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}

@main
struct RoSPTPlayApp: App {
    var body: some Scene {
        WindowGroup {
            GameView().ignoresSafeArea()
        }
    }
}
