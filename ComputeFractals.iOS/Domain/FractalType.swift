//
//  FractalType.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/25/26.
//

import Foundation

enum FractalType: Int, CaseIterable, Identifiable {
    case mandelbrot = 0
    case julia = 1
    case multibrot = 2
    case newton = 3
    
    var id: Int { self.rawValue }
    
    var displayName: String {
        switch self {
        case .mandelbrot: return "Mandelbrot"
        case .julia: return "Julia"
        case .multibrot: return "Multibrot"
        case .newton: return "Newton"
        }
    }
}
