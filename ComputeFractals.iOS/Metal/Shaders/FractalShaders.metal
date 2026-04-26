//
//  FractalShaders.metal
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/25/26.
//

#include <metal_stdlib>
using namespace metal;

struct FractalUniforms {
    float2 center;
    float scale;
    float aspectRatio;
    uint2 renderSize;
    
    int maxIterations;
    int effectiveIterations;
    float escapeRadius;
    int fractalType;
    
    int palette;
    float2 juliaC;
    float multibrotPower;
    uint smoothColoring;
    
    int renderQuality;
    int padding;
};

float3 getColor(float t, int palette) {
    if (t >= 1.0) return float3(0.01, 0.01, 0.03);
    
    float3 a, b, c, d;
    
    switch (palette) {
        case 0:
            return float3(t);
        case 1:
            a = float3(0.5, 0.5, 0.5); b = float3(0.5, 0.5, 0.5);
            c = float3(1.0, 1.0, 1.0); d = float3(0.0, 0.10, 0.20);
            break;
        case 2:
            a = float3(0.5, 0.5, 0.5); b = float3(0.5, 0.5, 0.5);
            c = float3(1.0, 1.0, 0.0); d = float3(0.3, 0.20, 0.20);
            break;
        case 3:
            a = float3(0.5, 0.5, 0.5); b = float3(0.5, 0.5, 0.5);
            c = float3(1.0, 1.0, 1.0); d = float3(0.26, 0.41, 0.30);
            break;
        case 4:
            a = float3(0.8, 0.8, 0.9); b = float3(0.2, 0.2, 0.2);
            c = float3(1.0, 1.0, 1.0); d = float3(0.0, 0.33, 0.67);
            break;
        case 5:
            a = float3(0.5, 0.5, 0.5); b = float3(0.5, 0.5, 0.5);
            c = float3(1.0, 0.7, 0.4); d = float3(0.0, 0.15, 0.20);
            break;
        case 6:
            a = float3(0.5, 0.5, 0.5); b = float3(0.5, 0.5, 0.5);
            c = float3(1.0, 1.0, 0.5); d = float3(0.8, 0.90, 0.30);
            break;
        case 7:
            a = float3(0.5, 0.5, 0.5); b = float3(0.5, 0.5, 0.5);
            c = float3(2.0, 1.0, 0.0); d = float3(0.5, 0.20, 0.25);
            break;
        default:
            return float3(t);
    }
    
    return a + b * cos(6.28318 * (c * t + d));
}

float2 complex_pow(float2 z, float p) {
    float r = length(z);
    if (r < 1e-10) return float2(0.0);
    float theta = atan2(z.y, z.x);
    float rn = pow(r, p);
    return float2(rn * cos(p * theta), rn * sin(p * theta));
}

float calculate_t(int i, float2 z, int maxIter, bool smooth) {
    if (i >= maxIter) return 1.0;
    
    float t = (float)i / (float)maxIter;
    if (smooth) {
        float zz = max(dot(z, z), 1.0001);
        float log_zn = log(zz) / 2.0;
        float log_log_zn = log(max(log_zn / log(2.0), 1e-6));
        float nu = log_log_zn / log(2.0);
        t = ((float)i + 1.0 - nu) / (float)maxIter;
        t = clamp(t, 0.0, 1.0);
    }
    return t;
}

kernel void mandelbrot_compute(texture2d<float, access::write> output [[texture(0)]],
                               constant FractalUniforms &uniforms [[buffer(0)]],
                               uint2 gid [[thread_position_in_grid]]) {
    if (gid.x >= uniforms.renderSize.x || gid.y >= uniforms.renderSize.y) return;
    
    float2 uv = float2(gid) / float2(uniforms.renderSize);
    float width = uniforms.scale * uniforms.aspectRatio;
    float2 c = float2(uniforms.center.x + (uv.x - 0.5) * width,
                      uniforms.center.y - (uv.y - 0.5) * uniforms.scale);
    
    float2 z = float2(0.0);
    int i;
    float escRadSq = uniforms.escapeRadius * uniforms.escapeRadius;
    
    for (i = 0; i < uniforms.effectiveIterations; i++) {
        z = float2(z.x * z.x - z.y * z.y + c.x, 2.0 * z.x * z.y + c.y);
        if (dot(z, z) > escRadSq) break;
    }
    
    float t = calculate_t(i, z, uniforms.effectiveIterations, uniforms.smoothColoring != 0);
    output.write(float4(getColor(t, uniforms.palette), 1.0), gid);
}

kernel void julia_compute(texture2d<float, access::write> output [[texture(0)]],
                          constant FractalUniforms &uniforms [[buffer(0)]],
                          uint2 gid [[thread_position_in_grid]]) {
    if (gid.x >= uniforms.renderSize.x || gid.y >= uniforms.renderSize.y) return;
    
    float2 uv = float2(gid) / float2(uniforms.renderSize);
    float width = uniforms.scale * uniforms.aspectRatio;
    float2 z = float2(uniforms.center.x + (uv.x - 0.5) * width,
                      uniforms.center.y - (uv.y - 0.5) * uniforms.scale);
    
    float2 c = uniforms.juliaC;
    int i;
    float escRadSq = uniforms.escapeRadius * uniforms.escapeRadius;
    
    for (i = 0; i < uniforms.effectiveIterations; i++) {
        z = float2(z.x * z.x - z.y * z.y + c.x, 2.0 * z.x * z.y + c.y);
        if (dot(z, z) > escRadSq) break;
    }
    
    float t = calculate_t(i, z, uniforms.effectiveIterations, uniforms.smoothColoring != 0);
    output.write(float4(getColor(t, uniforms.palette), 1.0), gid);
}

kernel void multibrot_compute(texture2d<float, access::write> output [[texture(0)]],
                              constant FractalUniforms &uniforms [[buffer(0)]],
                              uint2 gid [[thread_position_in_grid]]) {
    if (gid.x >= uniforms.renderSize.x || gid.y >= uniforms.renderSize.y) return;
    
    float2 uv = float2(gid) / float2(uniforms.renderSize);
    float width = uniforms.scale * uniforms.aspectRatio;
    float2 c = float2(uniforms.center.x + (uv.x - 0.5) * width,
                      uniforms.center.y - (uv.y - 0.5) * uniforms.scale);
    
    float2 z = float2(0.0);
    int i;
    float escRadSq = uniforms.escapeRadius * uniforms.escapeRadius;
    
    for (i = 0; i < uniforms.effectiveIterations; i++) {
        z = complex_pow(z, uniforms.multibrotPower) + c;
        if (dot(z, z) > escRadSq) break;
    }
    
    float t = calculate_t(i, z, uniforms.effectiveIterations, uniforms.smoothColoring != 0);
    output.write(float4(getColor(t, uniforms.palette), 1.0), gid);
}

kernel void newton_compute(texture2d<float, access::write> output [[texture(0)]],
                           constant FractalUniforms &uniforms [[buffer(0)]],
                           uint2 gid [[thread_position_in_grid]]) {
    if (gid.x >= uniforms.renderSize.x || gid.y >= uniforms.renderSize.y) return;
    
    float2 uv = float2(gid) / float2(uniforms.renderSize);
    float width = uniforms.scale * uniforms.aspectRatio;
    float2 z = float2(uniforms.center.x + (uv.x - 0.5) * width,
                      uniforms.center.y - (uv.y - 0.5) * uniforms.scale);
    
    int i;
    float toleranceSq = 1e-12;
    
    for (i = 0; i < uniforms.effectiveIterations; i++) {
        float x2 = z.x * z.x;
        float y2 = z.y * z.y;
        float xy = z.x * z.y;
        
        float r2 = x2 - y2;
        float i2 = 2.0 * xy;
        
        float r3 = r2 * z.x - i2 * z.y - 1.0;   // real part of (z^3 - 1)
        float i3 = r2 * z.y + i2 * z.x;           // imag part of (z^3 - 1)
        
        float dr = 3.0 * r2;
        float di = 3.0 * i2;
        
        float denom = dr * dr + di * di;
        if (denom < 1e-15) break;
        
        float2 step = float2((r3 * dr + i3 * di) / denom,
                             (i3 * dr - r3 * di) / denom);
        z -= step;
        
        if (dot(step, step) < toleranceSq) break;
    }
    
    float angle = atan2(z.y, z.x);
    if (angle < 0.0) angle += 6.28318530718;
    float t = angle / 6.28318530718;
    
    float brightness = 1.0 - (float)i / (float)uniforms.effectiveIterations;
    
    output.write(float4(getColor(t, uniforms.palette) * brightness, 1.0), gid);
}


struct DisplayVertexOut {
    float4 position [[position]];
    float2 uv;
};

vertex DisplayVertexOut display_vertex(uint vid [[vertex_id]]) {
    float2 points[] = { float2(-1, -1), float2(3, -1), float2(-1, 3) };
    DisplayVertexOut out;
    out.position = float4(points[vid], 0, 1);
    out.uv = points[vid] * 0.5 + 0.5;
    out.uv.y = 1.0 - out.uv.y;
    return out;
}

fragment float4 display_fragment(DisplayVertexOut in [[stage_in]],
                                 texture2d<float> tex [[texture(0)]]) {
    constexpr sampler s(address::clamp_to_edge, filter::linear);
    return tex.sample(s, in.uv);
}
