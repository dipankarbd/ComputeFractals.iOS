//
//  TextureManager.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/28/26.
//

import Metal

class TextureManager {
    let device: MTLDevice
    var outputTexture: MTLTexture?
    
    init(device: MTLDevice) {
        self.device = device
    }
    
    func updateTexture(size: CGSize) {
        let width = max(1, Int(size.width))
        let height = max(1, Int(size.height))
        
        if outputTexture?.width == width && outputTexture?.height == height {
            return
        }
        
        let descriptor = MTLTextureDescriptor.texture2DDescriptor(
            pixelFormat: .bgra8Unorm,
            width: width,
            height: height,
            mipmapped: false
        )
        descriptor.usage = [.shaderRead, .shaderWrite]
        descriptor.storageMode = .private
        
        outputTexture = device.makeTexture(descriptor: descriptor)
    }
}
