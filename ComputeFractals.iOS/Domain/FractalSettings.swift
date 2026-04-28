//
//  FractalSettings.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/28/26.
//

import Foundation
import Observation

@Observable
class FractalSettings {
    var fractalType: FractalType = .mandelbrot
    var maxIterations: Int = 300
    var escapeRadius: Double = 4.0
    var colorPalette: ColorPalette = .grayscale
    
    // fractal specific parameters
    var juliaCReal: Double = -0.8
    var juliaCImag: Double = 0.156
    var multibrotPower: Double = 3.0
    
    // rendering options
    var smoothColoringEnabled: Bool = true
    var renderQuality: RenderQuality = .balanced
    
    func resetToDefaults() {
        maxIterations = 300
        escapeRadius = 4.0
        colorPalette = .grayscale
        juliaCReal = -0.8
        juliaCImag = 0.156
        multibrotPower = 3.0
        smoothColoringEnabled = true
        renderQuality = .balanced
    }
    
    func effectiveIterations(isInteracting: Bool) -> Int {
        if renderQuality == .interactive {
            return min(maxIterations, 200)
        }
        
        return maxIterations
    }
}
