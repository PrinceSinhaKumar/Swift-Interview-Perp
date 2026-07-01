//
//  NavigationManager.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 27/06/26.
//

import Foundation
import SwiftUI

@Observable
final class NavigationManager {
    
    // MARK: — Push paths (one per tab)
    // Each tab has its own NavigationPath so tabs don't
    // share or interfere with each other's back stacks.
    var swiftUIPath = NavigationPath()
    var combinePath = NavigationPath()
    var swiftConcurrencyPath = NavigationPath()
    
    // MARK: — Modal state
    // Optional: when non-nil, the sheet is shown.
    // Setting to nil dismisses it.
    
    var sheet: ModalDestination?
    var fullScreen: ModalDestination?
    
    // MARK: — Push actions
    
    /// Push any Hashable route onto a specific tab's stack.
    func push(_ route: AppRoutes, in tab: Tabs) {
        switch tab {
        case .swiftUI:
            swiftUIPath.append(route)
        case .combine:
            combinePath.append(route)
        case .swiftConcurrency:
            swiftConcurrencyPath.append(route)
        }
    }
    
    /// Pop one screen from a tab's stack.
    func pop(in tab: Tabs) {
        switch tab {
        case .swiftUI:
            if !swiftUIPath.isEmpty { swiftUIPath.removeLast() }
        case .combine:
            if !combinePath.isEmpty { combinePath.removeLast() }
        case .swiftConcurrency:
            if !swiftConcurrencyPath.isEmpty { swiftConcurrencyPath.removeLast() }
        }
    }
    
    /// Pop to root from a tab's stack
    func popToRoot(in tab: Tabs) {
        switch tab {
        case .swiftUI:
            swiftUIPath.removeLast(swiftUIPath.count)
        case .combine:
            combinePath.removeLast(combinePath.count)
        case .swiftConcurrency:
            swiftConcurrencyPath.removeLast(swiftConcurrencyPath.count)
        }
    }
    
    // MARK: — Modal actions
    
    func presentSheet(_ modelDestination: ModalDestination) {
        sheet  = modelDestination
    }
    
    func presentFullSheet(_ modelDestination: ModalDestination) {
        fullScreen = modelDestination
    }
    
    func dismissSheet() {
        sheet = nil
    }
    
    func dismissFullscreen() {
        fullScreen = nil
    }
    
    func dismissAll() {
        sheet = nil
        fullScreen = nil
    }
}
