# ComputeFractals.iOS

A SwiftUI + Metal fractal explorer for iPhone and iPad.

This project was built to learn and apply **Metal compute shaders** in a real interactive app. It renders fractals on the GPU while using SwiftUI for the interface and touch controls.

## Features

- Metal compute shader rendering
- SwiftUI interface
- iPhone and iPad support
- Mandelbrot, Julia, Multibrot, and Newton fractals
- Pan, pinch-to-zoom, and double-tap reset
- Multiple color palettes
- Preset fractal locations
- Adjustable iteration count and escape radius
- Clean modular architecture

## Tech Stack

- Swift
- SwiftUI
- Metal
- MetalKit
- iOS / iPadOS

## Architecture

```text
Domain        Fractal models, settings, presets
Interaction   Viewport and gesture handling
Metal         Compute pipelines, textures, rendering
UI            SwiftUI views and adaptive layout
```

## Learning Goal

The main goal of this project is to understand how Metal compute shaders can be used for GPU-based numerical and visual computation, including:

- dispatching compute kernels
- writing GPU results into textures
- displaying computed textures in an MTKView
- passing uniforms from Swift to Metal
- structuring a SwiftUI app around a Metal renderer

## Screenshots

![Mandelbrot Fractal](Screenshots/screenshot1.png)
![Julia Set](Screenshots/screenshot2.png)
![Multibrot Fractal](Screenshots/screenshot3.png)
![Fractal Settings](Screenshots/screenshot4.png)
![Fractal Settings](Screenshots/screenshot5.png)