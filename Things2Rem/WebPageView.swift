//
//  WebPageView.swift
//  UIExamples
//
//  Created by KOKUGO CHO on 2025/9/25.
//

import SwiftUI
import WebKit


struct WebPageView: View {
    @State private var page = WebPage()
    let htmlFileName: String  // parameter for the HTML file
        
        var body: some View {
            NavigationStack {
                WebView(page)
                    .navigationTitle(page.title)
                    .onAppear {
                        let pageHtml = Bundle.main.loadHtml(htmlFileName)
                        page.load(html: pageHtml, baseURL: URL(string: "about:blank")!)
                    }
            }
        }
}

#Preview {
    WebPageView(htmlFileName: "index.html")
}
