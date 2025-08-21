//
//  CommonFunctions.swift
//  trending-movies-ios
//
//  Created by Harvin Shibu on 21/08/25.
//

import Foundation

final class CommonFunctions {
    static let shared = CommonFunctions()
    
    private init() {}
    
    // MARK: - Functions
    func modelToJSONString<T: Encodable>(_ model: T) -> String? {
        let encoder = JSONEncoder()
        encoder.outputFormatting = .prettyPrinted // optional
        do {
            let data = try encoder.encode(model)
            return String(data: data, encoding: .utf8)
        } catch {
            print("Failed to encode model: \(error)")
            return nil
        }
    }
}
