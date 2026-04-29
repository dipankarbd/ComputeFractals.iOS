//
//  HelpOverlayView.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/29/26.
//

import SwiftUI

struct HelpOverlayView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Touch Gestures")) {
                    Label("Drag to Pan", systemImage: "hand.draw")
                    Label("Pinch to Zoom", systemImage: "arrow.up.left.and.arrow.down.right")
                    Label("Double Tap", systemImage: "arrow.counterclockwise")
                        .badge("Resets View")
                }
                
                Section(header: Text("Fractal Engine")) {
                    Text("Supported: Mandelbrot, Julia, Multibrot, and Newton.")
                    Text("Use 'Max Iterations' to increase detail in deep areas.")
                    Text("'Smooth Coloring' applies a mathematical log-log renormalization for continuous gradients.")
                }
                
                Section(header: Text("Reset Options")) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Reset Parameters")
                            .font(.subheadline.bold())
                        Text("Restores sliders, iterations, and colors to defaults while keeping your current location.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 2)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Reset Viewport")
                            .font(.subheadline.bold())
                        Text("Restores the zoom and position to the default overview for the current fractal type.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 2)
                }
                
                Section(header: Text("Technical Note")) {
                    Text("This explorer uses standard 32-bit Float rendering on the GPU. You can zoom up to approx. 10 million times (1e+07) before reaching the hardware's precision limits.")
                }
            }
            .navigationTitle("How to Explore")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
