//
//  MetalView.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/28/26.
//

import SwiftUI
import MetalKit

struct MetalView: UIViewRepresentable {
    var viewportController: ViewportController
    var settings: FractalSettings
    var gestureState: GestureStateModel
    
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
        context.coordinator.renderer?.viewport = viewportController.viewport
        context.coordinator.renderer?.settings = settings
        context.coordinator.renderer?.gestureState = gestureState
        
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

