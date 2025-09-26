//
//  Bundle-load.swift
//  UIExamples
//
//  Created by KOKUGO CHO on 2025/9/25.
//


//
//  Bundle-Decodable.swift
//  MoonShot
//
//  Created by KOKUGO CHO on 2025/7/26.
//

import Foundation

extension Bundle {
    func loadHtml(_ file: String) -> String {
        guard let url = self.url(forResource: file, withExtension: nil, subdirectory: "Html") else {
            fatalError("Failed to locate \(file) in bundle.")
        }

        guard let data = try? Data(contentsOf: url) else {
            fatalError("Failed to load \(file) from bundle.")
        }

        return String(data: data, encoding: .utf8) ?? "Fail to load"
    }
}
