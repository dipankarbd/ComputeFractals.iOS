//
//  AdaptiveRootView.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/29/26.
//

import SwiftUI

struct AdaptiveRootView: View {
    @State private var settings = FractalSettings()
    @State private var viewportController = ViewportController()
    @State private var gestureState = GestureStateModel()
    
    @Environment(\.horizontalSizeClass) var sizeClass
    @State private var showingSettings = false
    
    var body: some View {
        Group {
            if sizeClass == .regular {
                // iPad Layout: Sidebar
                NavigationSplitView {
                    ControlPanelView(settings: settings, viewportController: viewportController)
                        .navigationTitle("Fractal Explorer")
                } detail: {
                    FractalCanvasView(viewportController: viewportController,
                                      settings: settings,
                                      gestureState: gestureState)
                    .navigationTitle(settings.fractalType.displayName)
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarTrailing) {
                            Button(action: { viewportController.reset(for: settings.fractalType) }) {
                                Image(systemName: "arrow.counterclockwise")
                            }
                        }
                    }
                }
            } else {
                // iPhone Layout: Overlay with Sheet
                ZStack {
                    FractalCanvasView(viewportController: viewportController,
                                      settings: settings,
                                      gestureState: gestureState)
                    
                    VStack {
                        Spacer()
                        HStack {
                            Spacer()
                            Button(action: { showingSettings.toggle() }) {
                                Image(systemName: "slider.horizontal.3")
                                    .font(.title2.bold())
                                    .padding()
                                    .background(Color.black.opacity(0.7))
                                    .clipShape(Circle())
                                    .foregroundColor(.white)
                                    .shadow(radius: 5)
                            }
                            .padding()
                        }
                    }
                }
                .sheet(isPresented: $showingSettings) {
                    NavigationView {
                        ControlPanelView(settings: settings, viewportController: viewportController)
                            .navigationTitle("Fractal Settings")
                            .toolbar {
                                ToolbarItem(placement: .confirmationAction) {
                                    Button("Done") { showingSettings = false }
                                }
                            }
                    }
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}
