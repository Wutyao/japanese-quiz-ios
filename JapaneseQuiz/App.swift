import SwiftUI
import WebKit

final class LocalHTMLHandler: NSObject, WKURLSchemeHandler {
    func webView(_ webView: WKWebView, start task: WKURLSchemeTask) {
        guard let requestURL = task.request.url else {
            task.didFailWithError(NSError(domain: "JapaneseQuiz", code: 1, userInfo: [NSLocalizedDescriptionKey: "无效的本地地址"]))
            return
        }
        guard let fileURL = Bundle.main.url(forResource: "index", withExtension: "html", subdirectory: "Web") else {
            task.didFailWithError(NSError(domain: "JapaneseQuiz", code: 2, userInfo: [NSLocalizedDescriptionKey: "未找到内置网页"]))
            return
        }
        do {
            let data = try Data(contentsOf: fileURL)
            let response = URLResponse(
                url: requestURL,
                mimeType: "text/html",
                expectedContentLength: data.count,
                textEncodingName: "utf-8"
            )
            task.didReceive(response)
            task.didReceive(data)
            task.didFinish()
        } catch {
            task.didFailWithError(error)
        }
    }

    func webView(_ webView: WKWebView, stop task: WKURLSchemeTask) {}
}

struct QuizWebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.websiteDataStore = .default()
        configuration.defaultWebpagePreferences.allowsContentJavaScript = true
        configuration.setURLSchemeHandler(LocalHTMLHandler(), forURLScheme: "quiz")

        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.scrollView.bounces = false
        if let url = URL(string: "quiz://local/index.html") {
            webView.load(URLRequest(url: url))
        }
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}
}

@main
struct JapaneseQuizApp: App {
    var body: some Scene {
        WindowGroup {
            QuizWebView()
                .ignoresSafeArea()
                .preferredColorScheme(.light)
        }
    }
}
