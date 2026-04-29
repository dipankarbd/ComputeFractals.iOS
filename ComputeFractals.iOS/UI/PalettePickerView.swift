//
//  PalettePickerView.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/29/26.
//


import SwiftUI

struct PalettePickerView: View {
    @Binding var selection: ColorPalette
    
    var body: some View {
        Picker("Color Theme", selection: $selection) {
            ForEach(ColorPalette.allCases) { palette in
                HStack {
                    Text(palette.displayName)
                }.tag(palette)
            }
        }
    }
}
