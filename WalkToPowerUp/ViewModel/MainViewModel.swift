//
//  ViewModel.swift
//  WalkToPowerUp
//
//  Created by Matthew on 1/6/26.
//

import Foundation
import Combine
import SwiftData

@MainActor
final class MainViewModel: ObservableObject {
    @Published var title: String = "WalkToPowerUp"
    @Published var points: Int = 0
    @Published var todaySteps: Int = 0
    @Published var lastResultText: String?

    @Published private(set) var weapon: Weapon?
    var weaponImageName: String? { weapon?.imageName }
    var weaponTitle: String { weapon?.name ?? "무기" }

    private let context: ModelContext

    init(context: ModelContext? = nil) {
        // 외부 주입이 없으면 전역 컨테이너에서 가져오도록 구성 가능
        if let context {
            self.context = context
        } else {
            // 임시: 앱 전역에서 주입하도록 바꾸는 걸 추천
            fatalError("ModelContext must be injected into MainViewModel")
        }
    }

    func onAppear() async {
        await loadWeaponIfNeeded()
        // TODO: HealthKit에서 걸음 수 불러오기 → points 세팅
    }

    private func loadWeaponIfNeeded() async {
        do {
            let descriptor = FetchDescriptor<Weapon>(sortBy: [SortDescriptor(\.level, order: .reverse)])
            let weapons = try context.fetch(descriptor)
            if let first = weapons.first {
                self.weapon = first
            } else {
                // 첫 실행: 기본 무기 생성
                let starter = Weapon(name: "Wooden Sword", imageName: "weapon_wooden_sword")
                context.insert(starter)
                self.weapon = starter
            }
            self.title = weaponTitle
        } catch {
            print("Failed to fetch Weapon: \(error)")
        }
    }

    var canEnhance: Bool { points >= 10 }

    func enhance() {
        guard canEnhance, let weapon else { return }
        points -= 10
        let success = Bool.random()
        if success {
            weapon.level += 1
            lastResultText = "강화 성공! Lv.\(weapon.level)"
        } else {
            lastResultText = "강화 실패"
        }
        self.title = weaponTitle + " Lv.\(weapon.level)"
    }
}
