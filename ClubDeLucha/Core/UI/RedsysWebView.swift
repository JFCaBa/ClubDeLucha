//
//  WebView.swift
//  ClubDeLucha
//
//  Created by Jose on 05/03/2026.
//

import SwiftUI
import WebKit

struct RedsysWebView: UIViewRepresentable {
    let paymentInfo: RedsysPaymentInfo
    let onCompletion: (Bool) -> Void
    
    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator
        return webView
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        if context.coordinator.isInitialLoad {
            context.coordinator.isInitialLoad = false
            
            // Redsys requires a POST request with the parameters
            let html = """
            <html>
            <body onload="document.forms[0].submit()">
            <form method="post" action="\(paymentInfo.url)">
                <input type="hidden" name="Ds_SignatureVersion" value="\(paymentInfo.signatureVersion)">
                <input type="hidden" name="Ds_MerchantParameters" value="\(paymentInfo.parameters)">
                <input type="hidden" name="Ds_Signature" value="\(paymentInfo.signature)">
            </form>
            </body>
            </html>
            """
            uiView.loadHTMLString(html, baseURL: nil)
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(onCompletion: onCompletion)
    }
    
    class Coordinator: NSObject, WKNavigationDelegate {
        let onCompletion: (Bool) -> Void
        var isInitialLoad = true
        
        init(onCompletion: @escaping (Bool) -> Void) {
            self.onCompletion = onCompletion
        }
        
        func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            if let url = navigationAction.request.url {
                print("WebView navigating to: \(url.absoluteString)")
                
                // Check for the success/failure redirects defined in the backend
                if url.absoluteString.contains("/success") {
                    onCompletion(true)
                    decisionHandler(.cancel)
                    return
                } else if url.absoluteString.contains("/failure") {
                    onCompletion(false)
                    decisionHandler(.cancel)
                    return
                }
            }
            decisionHandler(.allow)
        }
    }
}
