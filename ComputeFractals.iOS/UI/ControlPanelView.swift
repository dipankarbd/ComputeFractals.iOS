//
//  ControlPanelView.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/29/26.
//

import SwiftUI

struct ControlPanelView: View {
    @Bindable var settings: FractalSettings
    @Bindable var viewportController: ViewportController
    
    @State private var showingHelp = false
    
    var body: some View {
        Form {
            Section(header: Text("Fractal Engine")) {
                Picker("Type", selection: $settings.fractalType) {
                    ForEach(FractalType.allCases) { type in
                        Text(type.displayName).tag(type)
                    }
                }
                .onChange(of: settings.fractalType) { _, newValue in
                    viewportController.reset(for: newValue)
                }
                
                Picker("Quality", selection: $settings.renderQuality) {
                    ForEach(RenderQuality.allCases) { q in
                        Text(q.displayName).tag(q)
                    }
                }
            }
            
            Section(header: Text("Parameters")) {
                VStack(alignment: .leading) {
                    HStack {
                        Text("Max Iterations")
                        Spacer()
                        Text("\(settings.maxIterations)")
                            .foregroundColor(.secondary)
                    }
                    Slider(value: Binding(
                        get: { Double(settings.maxIterations) },
                        set: { settings.maxIterations = Int($0) }
                    ), in: 50...5000, step: 50)
                }
                
                if settings.fractalType == .multibrot {
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Power")
                            Spacer()
                            Text("\(settings.multibrotPower, specifier: "%.2f")")
                                .foregroundColor(.secondary)
                        }
                        Slider(value: $settings.multibrotPower, in: 2.0...8.0)
                    }
                }
                
                VStack(alignment: .leading) {
                    HStack {
                        Text("Escape Radius")
                        Spacer()
                        Text("\(settings.escapeRadius, specifier: "%.1f")")
                            .foregroundColor(.secondary)
                    }
                    Slider(value: $settings.escapeRadius, in: 2.0...16.0)
                }
                
                Toggle("Smooth Coloring", isOn: $settings.smoothColoringEnabled)
            }
            
            if settings.fractalType == .julia {
                Section(header: Text("Julia Set Constants")) {
                    VStack(alignment: .leading) {
                        Text("Real (c.re): \(settings.juliaCReal, specifier: "%.4f")")
                        Slider(value: $settings.juliaCReal, in: -2.0...2.0)
                    }
                    VStack(alignment: .leading) {
                        Text("Imaginary (c.im): \(settings.juliaCImag, specifier: "%.4f")")
                        Slider(value: $settings.juliaCImag, in: -2.0...2.0)
                    }
                }
            }
            
            Section(header: Text("Appearance")) {
                PalettePickerView(selection: $settings.colorPalette)
            }
            
            Section {
                Button(action: { settings.resetToDefaults() }) {
                    Label("Reset Parameters", systemImage: "slider.horizontal.2.gobackward")
                }
                
                Button(role: .destructive, action: { viewportController.reset(for: settings.fractalType) }) {
                    Label("Reset Viewport", systemImage: "arrow.counterclockwise")
                }
                
                Button(action: { showingHelp = true }) {
                    Label("Show Help & Controls", systemImage: "questionmark.circle")
                }
            }
        }
        .sheet(isPresented: $showingHelp) {
            HelpOverlayView()
        }
    }
}
