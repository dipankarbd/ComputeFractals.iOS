//
//  ShaderTypes.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/25/26.
//

import simd

struct FractalUniforms {
    var center: simd_float2
    var scale: Float
    var aspectRatio: Float
    var renderSize: simd_uint2
    
    var maxIterations: Int32
    var effectiveIterations: Int32
    var escapeRadius: Float
    var fractalType: Int32
    
    var palette: Int32
    var juliaC: simd_float2
    var multibrotPower: Float
    var smoothColoring: UInt32
    
    var renderQuality: Int32
    var padding: Int32 = 0
}
