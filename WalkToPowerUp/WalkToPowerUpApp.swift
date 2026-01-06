//
//  WalkToPowerUpApp.swift
//  WalkToPowerUp
//
//  Created by Matthew on 1/6/26.
//

import SwiftUI
import SwiftData

@main
struct WalkToPowerUpApp: App {
    // TODO: 나중에 Weapon, Player 등으로 교체
    // 일단 SwiftData가 급하지 않다면 주석처리하거나 제거 가능
    // let container: ModelContainer = try! ModelContainer(for: Schema([Weapon.self, Player.self]))

    @StateObject private var appCoordinator = AppCoordinator()

    var body: some Scene {
        WindowGroup {
            appCoordinator.rootView
                // .modelContainer(container) // SwiftData 준비되면 주입
        }
    }
}
