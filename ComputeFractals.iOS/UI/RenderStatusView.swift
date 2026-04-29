//
//  RenderStatusView.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/29/26.
//

import Foundation
import SwiftUI

struct RenderStatusView: View {
    var settings: FractalSettings
    let viewport: ComplexViewport
    
    private var zoomFactor: Double {
        1.0 / viewport.scale
    }
    
    private var zoomValue: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        
        if zoomFactor < 0.1 {
            formatter.maximumFractionDigits = 3
        } else if zoomFactor < 10 {
            formatter.maximumFractionDigits = 2
        } else if zoomFactor < 100 {
            formatter.maximumFractionDigits = 1
        } else {
            formatter.maximumFractionDigits = 0
        }
        
        let formattedNumber = formatter.string(from: NSNumber(value: zoomFactor)) ?? String(format: "%.0f", zoomFactor)
        return formattedNumber + "x"
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(settings.fractalType.displayName)
                .font(.caption.bold())
                .foregroundColor(.accentColor)
            
            HStack(spacing: 4) {
                Text("Zoom:")
                    .opacity(0.6)
                Text(zoomValue)
            }
            
            HStack(spacing: 4) {
                Text("Pos:")
                    .opacity(0.6)
                Text("(\(String(format: "%.4f", viewport.centerX)), \(String(format: "%.4f", viewport.centerY)))")
            }
        }
        .font(.system(size: 10, design: .monospaced))
        .padding(8)
        .background(Color.black.opacity(0.7))
        .cornerRadius(6)
        .foregroundColor(.white)
    }
}
