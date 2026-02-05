//
//  Person.swift
//  WalkToPowerUp
//
//  Created by Matthew on 2/5/26.
//

import Foundation
import SwiftData

@Model
final class Person {
    @Attribute(.unique) var id: UUID
    var userName: String
    var walkingCount: Int
    var weapon: Weapon?

    init(id: UUID = UUID(), userName: String, walkingCount: Int, weapon: Weapon?) {
        self.id = id
        self.userName = userName
        self.walkingCount = walkingCount
        self.weapon = weapon
    }
}
