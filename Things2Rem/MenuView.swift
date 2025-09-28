//
//  MenuView.swift
//  UIExamples
//
//  Created by KOKUGO CHO on 2025/8/5.
//

import SwiftUI

struct MenuItem: Identifiable {
    let id = UUID()
    let title: String
    let view: AnyView
    
    init(title: String, view: any View) {
        self.title = title
        self.view = AnyView(view)
    }
    
    func makeView() -> some View {
        view
    }
}

struct MenuView: View {
    let items: [MenuItem] = [
        MenuItem(title: "幸福心理学", view: WebPageView(htmlFileName: "幸福心理学.html")),
        MenuItem(title: "习得性乐观ABCDE", view: WebPageView(htmlFileName: "习得性乐观ABCDE.html")),
        MenuItem(title: "情绪调节", view: WebPageView(htmlFileName: "情绪调节.html")),
        MenuItem(title:"积极的情感关系", view: WebPageView(htmlFileName: "积极的情感关系.html"))
    ]
    
    var body: some View {
        NavigationStack {
            List(items) { item in
                NavigationLink {
                    item.makeView()
                } label: {
                    Text(item.title)
                }
            }
            .navigationTitle("积极心理学")
        }
    }
}

#Preview {
    MenuView()
}
