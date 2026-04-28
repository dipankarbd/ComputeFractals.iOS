//
//  MetalRenderer.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/28/26.
//

import Metal
import MetalKit
import SwiftUI

class MetalRenderer: NSObject, MTKViewDelegate {
    let device: MTLDevice
    let commandQueue: MTLCommandQueue
    
    let computeManager: ComputePipelineManager
    let renderManager: RenderPipelineManager
    let textureManager: TextureManager
    
    var viewport: ComplexViewport = .defaultMandelbrot
    var settings: FractalSettings = FractalSettings()
    var gestureState: GestureStateModel = GestureStateModel()
    
    var lastFrameTime: CFAbsoluteTime = CFAbsoluteTimeGetCurrent()
    
    init?(metalView: MTKView) {
        guard let device = MTLCreateSystemDefaultDevice() else {
            print("Metal is not supported on this device")
            return nil
        }
        
        guard let commandQueue = device.makeCommandQueue() else {
            print("Failed to create command queue")
            return nil
        }
        
        self.device = device
        self.commandQueue = commandQueue
        
        self.computeManager = ComputePipelineManager(device: device)
        self.renderManager = RenderPipelineManager(device: device, pixelFormat: metalView.colorPixelFormat)
        self.textureManager = TextureManager(device: device)
        
        super.init()
        
        metalView.device = device
        metalView.delegate = self
        metalView.framebufferOnly = false
    }
    
    func mtkView(_ view: MTKView, drawableSizeWillChange size: CGSize) {
        textureManager.updateTexture(size: size)
    }
    
    func draw(in view: MTKView) {
        if textureManager.outputTexture == nil {
            textureManager.updateTexture(size: view.drawableSize)
        }
        
        guard let drawable = view.currentDrawable,
              let displayPipeline = renderManager.displayPipelineState,
              let computePipeline = computeManager.pipeline(for: settings.fractalType),
              let outputTexture = textureManager.outputTexture else {
            return
        }
        
        let currentTime = CFAbsoluteTimeGetCurrent()
        lastFrameTime = currentTime
        
        let renderSize = simd_uint2(UInt32(outputTexture.width), UInt32(outputTexture.height))
        let aspect = Float(renderSize.x) / Float(renderSize.y)
        
        var uniforms = FractalUniforms(
            center: simd_float2(Float(viewport.centerX), Float(viewport.centerY)),
            scale: Float(viewport.scale),
            aspectRatio: aspect,
            renderSize: renderSize,
            maxIterations: Int32(settings.maxIterations),
            effectiveIterations: Int32(settings.effectiveIterations(isInteracting: gestureState.isInteracting)),
            escapeRadius: Float(settings.escapeRadius),
            fractalType: Int32(settings.fractalType.rawValue),
            palette: Int32(settings.colorPalette.rawValue),
            juliaC: simd_float2(Float(settings.juliaCReal), Float(settings.juliaCImag)),
            multibrotPower: Float(settings.multibrotPower),
            smoothColoring: settings.smoothColoringEnabled ? 1 : 0,
            renderQuality: Int32(settings.renderQuality.rawValue)
        )
        
        guard let commandBuffer = commandQueue.makeCommandBuffer() else { return }
        
        let computeEncoder = commandBuffer.makeComputeCommandEncoder()
        computeEncoder?.setComputePipelineState(computePipeline)
        computeEncoder?.setTexture(outputTexture, index: 0)
        computeEncoder?.setBytes(&uniforms, length: MemoryLayout<FractalUniforms>.size, index: 0)
        
        let w = computePipeline.threadExecutionWidth
        let h = computePipeline.maxTotalThreadsPerThreadgroup / w
        let threadsPerThreadgroup = MTLSize(width: w, height: h, depth: 1)
        
        let threadgroupsPerGrid = MTLSize(
            width: (Int(renderSize.x) + w - 1) / w,
            height: (Int(renderSize.y) + h - 1) / h,
            depth: 1
        )
        
        computeEncoder?.dispatchThreadgroups(threadgroupsPerGrid, threadsPerThreadgroup: threadsPerThreadgroup)
        computeEncoder?.endEncoding()
        
        if let renderPassDescriptor = view.currentRenderPassDescriptor {
            let renderEncoder = commandBuffer.makeRenderCommandEncoder(descriptor: renderPassDescriptor)
            renderEncoder?.setRenderPipelineState(displayPipeline)
            renderEncoder?.setFragmentTexture(outputTexture, index: 0)
            renderEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: 3)
            renderEncoder?.endEncoding()
        }
        
        commandBuffer.present(drawable)
        commandBuffer.commit()
    }
}

