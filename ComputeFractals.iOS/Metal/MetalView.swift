//
//  MetalView.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/28/26.
//

import SwiftUI
import MetalKit

struct MetalView: UIViewRepresentable {
    var viewport: ComplexViewport
    var fractalType: FractalType
    var maxIterations: Int
    var colorPalette: ColorPalette
    var escapeRadius: Double
    var juliaCReal: Double
    var juliaCImag: Double
    var multibrotPower: Double
    var smoothColoringEnabled: Bool
    var renderQuality: RenderQuality
    var isInteracting: Bool
    
    var settings: FractalSettings
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    func makeUIView(context: Context) -> MTKView {
        let mtkView = MTKView()
        mtkView.colorPixelFormat = .bgra8Unorm
        
        mtkView.contentScaleFactor = UIScreen.main.scale
        mtkView.drawableSize = mtkView.frame.size
        
        mtkView.isPaused = true
        mtkView.enableSetNeedsDisplay = true
        
        if let renderer = MetalRenderer(metalView: mtkView) {
            context.coordinator.renderer = renderer
        }
        
        return mtkView
    }
    
    func updateUIView(_ uiView: MTKView, context: Context) {
        context.coordinator.renderer?.viewport = viewport
        context.coordinator.renderer?.settings = settings
        context.coordinator.renderer?.isInteracting = isInteracting
        
        let newSize = CGSize(
            width: uiView.bounds.width * uiView.contentScaleFactor,
            height: uiView.bounds.height * uiView.contentScaleFactor
        )
        if uiView.drawableSize != newSize {
            uiView.drawableSize = newSize
        }
        
        uiView.setNeedsDisplay()
    }
    
    class Coordinator: NSObject {
        var parent: MetalView
        var renderer: MetalRenderer?
        
        init(_ parent: MetalView) {
            self.parent = parent
        }
    }
}

