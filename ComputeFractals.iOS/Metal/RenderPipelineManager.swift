//
//  RenderPipelineManager.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/28/26.
//

import Metal

class RenderPipelineManager {
    let device: MTLDevice
    var displayPipelineState: MTLRenderPipelineState?
    
    init(device: MTLDevice, pixelFormat: MTLPixelFormat) {
        self.device = device
        setupDisplayPipeline(pixelFormat: pixelFormat)
    }
    
    private func setupDisplayPipeline(pixelFormat: MTLPixelFormat) {
        let library = device.makeDefaultLibrary()
        let vertexFunction = library?.makeFunction(name: "display_vertex")
        let fragmentFunction = library?.makeFunction(name: "display_fragment")
        
        let pipelineDescriptor = MTLRenderPipelineDescriptor()
        pipelineDescriptor.label = "Display Pipeline"
        pipelineDescriptor.vertexFunction = vertexFunction
        pipelineDescriptor.fragmentFunction = fragmentFunction
        pipelineDescriptor.colorAttachments[0].pixelFormat = pixelFormat
        
        do {
            displayPipelineState = try device.makeRenderPipelineState(descriptor: pipelineDescriptor)
        } catch {
            print("Failed to create display pipeline: \(error)")
        }
    }
}
