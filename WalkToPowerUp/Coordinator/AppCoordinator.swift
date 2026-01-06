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
        let vm = MainViewModel()
        self.rootView = AnyView(
            NavigationStack {
                MainView(vm: vm)
            }
        )
    }

    func start() { }
}
