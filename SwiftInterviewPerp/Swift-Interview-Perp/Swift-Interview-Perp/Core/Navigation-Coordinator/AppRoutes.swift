//
//  AppRoutes.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 27/06/26.
//

import Foundation

enum AppRoutes: Hashable {
    case swiftUI
    case combine
    case swiftConcurrency
    
    var fileName: String {
        switch self {
        case .swiftUI:
            "swiftuiDetail"
        case .combine:
            "combineDetails"
        case .swiftConcurrency:
            "concurrencyDetail"
        }
    }
}
