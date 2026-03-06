//
//  RedsysWebView.swift
//  ClubDeLucha
//
//  Created by Jose on 06/03/2026.
//  Copyright © 2024 Jose Catala. All rights reserved.
//

import SwiftUI
import WebKit

struct RedsysWebView: UIViewRepresentable {
    let paymentInfo: RedsysPaymentInfo
    let onCompletion: (Bool) -> Void
    
    func makeCoordinator() -> Coordinator {
        Coordinator(onCompletion: onCompletion)
    }
    
    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator
        return webView
    }
    
    func updateUIView(_ webView: WKWebView, context: Context) {
        guard let url = URL(string: paymentInfo.merchantURL) else { return }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        
        let postData = [
            "Ds_MerchantParameters": paymentInfo.merchantParameters,
            "Ds_Signature": paymentInfo.signature,
            "Ds_SignatureVersion": paymentInfo.signatureVersion
        ]
        
        let postString = postData.map { "\($0.key)=\($0.value)" }.joined(separator: "&")
        request.httpBody = postString.data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        
        webView.load(request)
    }
    
    class Coordinator: NSObject, WKNavigationDelegate {
        let onCompletion: (Bool) -> Void
        
        init(onCompletion: @escaping (Bool) -> Void) {
            self.onCompletion = onCompletion
        }
        
        func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            if let url = navigationAction.request.url?.absoluteString {
                if url.contains("success") {
                    onCompletion(true)
                    decisionHandler(.cancel)
                    return
                } else if url.contains("error") || url.contains("cancel") {
                    onCompletion(false)
                    decisionHandler(.cancel)
                    return
                }
            }
            decisionHandler(.allow)
        }
    }
}
