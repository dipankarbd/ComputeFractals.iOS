//
//  ViewportController.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/28/26.
//

import SwiftUI 
import Observation

@Observable
class ViewportController {
    var viewport: ComplexViewport = .defaultMandelbrot
    
    func reset(for type: FractalType) {
        switch type {
        case .mandelbrot: viewport = .defaultMandelbrot
        case .julia: viewport = .defaultJulia
        case .multibrot: viewport = .defaultMultibrot
        case .newton: viewport = .defaultNewton
        }
    }
    
    func pan(delta: CGSize, viewSize: CGSize) {
        let aspectRatio = Double(viewSize.width / viewSize.height)
        let complexWidth = viewport.scale * aspectRatio
        
        let dx = (Double(delta.width) / Double(viewSize.width)) * complexWidth
        let dy = (Double(delta.height) / Double(viewSize.height)) * viewport.scale
        
        viewport.centerX -= dx
        viewport.centerY += dy
    }
    
    func zoom(factor: Double, anchor: CGPoint, viewSize: CGSize) {
        let oldScale = viewport.scale
        let newScale = oldScale / factor
        
        let clampedScale = max(1e-15, min(100.0, newScale))
        
        if clampedScale != oldScale {
            let (anchorX, anchorY) = viewport.complexCoordinate(for: anchor, in: viewSize)
            
            viewport.scale = clampedScale
            
            let (newAnchorX, newAnchorY) = viewport.complexCoordinate(for: anchor, in: viewSize)
            
            viewport.centerX += (anchorX - newAnchorX)
            viewport.centerY += (anchorY - newAnchorY)
        }
    }
}

