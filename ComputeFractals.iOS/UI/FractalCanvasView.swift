//
//  FractalCanvasView.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/29/26.
//

import SwiftUI

struct FractalCanvasView: View {
    var viewportController: ViewportController
    var settings: FractalSettings
    var gestureState: GestureStateModel
    
    @State private var lastTranslation: CGSize = .zero
    @State private var lastScale: CGFloat = 1.0
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .topTrailing) {
                MetalView(viewport: viewportController.viewport,
                          fractalType: settings.fractalType,
                          maxIterations: settings.maxIterations,
                          colorPalette: settings.colorPalette,
                          escapeRadius: settings.escapeRadius,
                          juliaCReal: settings.juliaCReal,
                          juliaCImag: settings.juliaCImag,
                          multibrotPower: settings.multibrotPower,
                          smoothColoringEnabled: settings.smoothColoringEnabled,
                          renderQuality: settings.renderQuality,
                          isInteracting: gestureState.isInteracting,
                          settings: settings)
                .edgesIgnoringSafeArea(.all)
                
                Color.black.opacity(0.001)
                    .gesture(
                        DragGesture(minimumDistance: 1.0)
                            .onChanged { value in
                                if !gestureState.isInteracting {
                                    gestureState.isInteracting = true
                                }
                                let delta = CGSize(
                                    width: value.translation.width - lastTranslation.width,
                                    height: value.translation.height - lastTranslation.height
                                )
                                lastTranslation = value.translation
                                viewportController.pan(delta: delta, viewSize: geometry.size)
                            }
                            .onEnded { _ in
                                lastTranslation = .zero
                                gestureState.isInteracting = false
                            }
                    )
                    .gesture(
                        MagnificationGesture()
                            .onChanged { value in
                                if !gestureState.isInteracting {
                                    gestureState.isInteracting = true
                                }
                                let delta = value / lastScale
                                lastScale = value
                                viewportController.zoom(factor: Double(delta),
                                                        anchor: CGPoint(x: geometry.size.width/2, y: geometry.size.height/2),
                                                        viewSize: geometry.size)
                            }
                            .onEnded { _ in
                                lastScale = 1.0
                                gestureState.isInteracting = false
                            }
                    )
                    .simultaneousGesture(
                        TapGesture(count: 2)
                            .onEnded {
                                withAnimation(.spring()) {
                                    viewportController.reset(for: settings.fractalType)
                                }
                            }
                    )
                
                RenderStatusView(settings: settings,
                                 viewport: viewportController.viewport)
                .padding()
            }
        }
    }
}
