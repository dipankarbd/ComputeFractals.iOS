//
//  ComplexViewport.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/25/26.
//

import Foundation
import CoreGraphics

struct ComplexViewport: Equatable {
    var centerX: Double
    var centerY: Double
    var scale: Double
    
    static let defaultMandelbrot = ComplexViewport(centerX: -0.75, centerY: 0.0, scale: 2.5)
    static let defaultJulia = ComplexViewport(centerX: 0.0, centerY: 0.0, scale: 3.0)
    static let defaultMultibrot = ComplexViewport(centerX: 0.0, centerY: 0.0, scale: 3.0)
    static let defaultNewton = ComplexViewport(centerX: 0.0, centerY: 0.0, scale: 3.0)
    
    func complexCoordinate(for point: CGPoint, in size: CGSize) -> (Double, Double) {
        let aspectRatio = Double(size.width / size.height)
        let width = scale * aspectRatio
        
        let x = centerX + (Double(point.x / size.width) - 0.5) * width
        let y = centerY - (Double(point.y / size.height) - 0.5) * scale
        
        return (x, y)
    }
}
