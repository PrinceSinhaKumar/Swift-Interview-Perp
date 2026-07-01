//
//  ModalDestination.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 27/06/26.
//

import Foundation

enum ModalDestination: Identifiable, Hashable {
    case detail(id: Int, from: AppRoutes)
    
    // Why Identifiable?
    // .sheet(item:) and .fullScreenCover(item:) require Identifiable.
    // SwiftUI uses `id` to know when the item changes
    // and whether to present or dismiss.
    var id: Int {
        switch self {
        case .detail(let id, let route):
            return id
        }
    }
    
    var route: AppRoutes {
        switch self {
        case .detail(let id, let route):
            return route
        }
    }
}
