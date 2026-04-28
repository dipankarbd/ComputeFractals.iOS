//
//  ComputePipelineManager.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/28/26.
//

import Metal

class ComputePipelineManager {
    let device: MTLDevice
    private var pipelines: [FractalType: MTLComputePipelineState] = [:]
    
    init(device: MTLDevice) {
        self.device = device
        setupPipelines()
    }
    
    private func setupPipelines() {
        let library = device.makeDefaultLibrary()
        
        let kernelNames: [FractalType: String] = [
            .mandelbrot: "mandelbrot_compute",
            .julia: "julia_compute",
            .multibrot: "multibrot_compute",
            .newton: "newton_compute"
        ]
        
        for (type, name) in kernelNames {
            if let function = library?.makeFunction(name: name) {
                do {
                    pipelines[type] = try device.makeComputePipelineState(function: function)
                } catch {
                    print("Failed to create compute pipeline for \(name): \(error)")
                }
            }
        }
    }
    
    func pipeline(for type: FractalType) -> MTLComputePipelineState? {
        return pipelines[type]
    }
}

