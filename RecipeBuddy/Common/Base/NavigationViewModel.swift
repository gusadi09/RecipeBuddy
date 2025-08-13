//
//  NavigationViewModel.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import Foundation

@Observable
final class NavigationViewModel {
    var stack: [PageRoute] = []
    
    func reset() {
        stack.removeAll()
    }
    
    func push(_ route: PageRoute) {
        stack.append(route)
    }
    
    func pop() {
        guard !stack.isEmpty else { return }
        stack.removeLast()
    }
    
    func replace(with routes: [PageRoute]) {
        stack = routes
    }
}
