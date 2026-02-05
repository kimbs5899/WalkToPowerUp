//
//  Model.swift
//  WalkToPowerUp
//
//  Created by Matthew on 1/6/26.
//

import Foundation
import SwiftData

@Model
final class Weapon {
    @Attribute(.unique) var id: UUID
    var name: String
    var level: Int
    var image: String // Asset Catalog에 있는 이름
    var weaponDescription: String

    init(id: UUID = UUID(), name: String, level: Int = 0, image: String, weaponDescription: String) {
        self.id = id
        self.name = name
        self.level = level
        self.image = image
        self.weaponDescription = weaponDescription
    }
}


