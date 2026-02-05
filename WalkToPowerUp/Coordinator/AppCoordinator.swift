//
//  SceneCoordinator.swift
//  WalkToPowerUp
//
//  Created by Matthew on 1/6/26.
//

import SwiftUI
import Combine

final class AppCoordinator: ObservableObject, Coordinator {
    @Published var rootView: AnyView
    var childCoordinators: [Coordinator] = []

    init() {
        self.rootView = AnyView(
            NavigationStack {
                MainView()
            }
        )
    }

    func start() { }
}
