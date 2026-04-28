//
//  RenderQuality.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/28/26.
//

import Foundation

enum RenderQuality: Int, CaseIterable, Identifiable {
    case interactive = 0
    case balanced = 1
    case highQuality = 2
    
    var id: Int { self.rawValue }
    
    var displayName: String {
        switch self {
        case .interactive: return "Interactive"
        case .balanced: return "Balanced"
        case .highQuality: return "High Quality"
        }
    }
}
