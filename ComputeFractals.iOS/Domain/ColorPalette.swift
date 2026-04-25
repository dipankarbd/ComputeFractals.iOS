//
//  ColorPalette.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/25/26.
//

import Foundation

enum ColorPalette: Int, CaseIterable, Identifiable {
    case grayscale = 0
    case electric = 1
    case solar = 2
    case nebula = 3
    case frost = 4
    case midnight = 5
    case toxic = 6
    case vaporwave = 7
    
    var id: Int { self.rawValue }
    
    var displayName: String {
        switch self {
        case .grayscale: return "Grayscale"
        case .electric: return "Electric Blue"
        case .solar: return "Solar Flare"
        case .nebula: return "Nebula"
        case .frost: return "Arctic Frost"
        case .midnight: return "Midnight"
        case .toxic: return "Neon Toxic"
        case .vaporwave: return "Vaporwave"
        }
    }
}
