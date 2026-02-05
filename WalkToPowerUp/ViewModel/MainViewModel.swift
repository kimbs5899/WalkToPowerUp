//
//  ViewModel.swift
//  WalkToPowerUp
//
//  Created by Matthew on 1/6/26.
//

import Foundation
import Combine
import SwiftData

class MainViewModel {
    public func upgradeChances(for level: Int) -> (success: Double, destroy: Double) {
        // Define success and destroy chances by current level (0...30). Values are probabilities from 0.0 to 1.0.
        // Example curve: start very high (~99%) and gradually decrease; from +10 introduce destroy chance.
        switch level {
        case ..<0: return (1.0, 0.0)
        case 0:  return (0.99, 0.0)
        case 1:  return (0.97, 0.0)
        case 2:  return (0.95, 0.0)
        case 3:  return (0.92, 0.0)
        case 4:  return (0.88, 0.0)
        case 5:  return (0.85, 0.0)
        case 6:  return (0.80, 0.0)
        case 7:  return (0.75, 0.0)
        case 8:  return (0.70, 0.0)
        case 9:  return (0.65, 0.0)
        case 10: return (0.55, 0.05) // from +10, destruction begins
        case 11: return (0.50, 0.07)
        case 12: return (0.45, 0.10)
        case 13: return (0.40, 0.12)
        case 14: return (0.35, 0.15)
        case 15: return (0.30, 0.18)
        case 16: return (0.27, 0.20)
        case 17: return (0.24, 0.22)
        case 18: return (0.21, 0.24)
        case 19: return (0.18, 0.26)
        case 20: return (0.16, 0.28)
        case 21: return (0.14, 0.30)
        case 22: return (0.12, 0.32)
        case 23: return (0.10, 0.34)
        case 24: return (0.09, 0.36)
        case 25: return (0.08, 0.38)
        case 26: return (0.07, 0.40)
        case 27: return (0.06, 0.42)
        case 28: return (0.05, 0.44)
        case 29: return (0.04, 0.46)
        default:
            // At level 30 (max), no further upgrades
            return (0.0, 0.0)
        }
    }
}

