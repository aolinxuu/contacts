import SwiftUI
import CoreImage.CIFilterBuiltins
import UIKit

struct GrainyGradientView: View {
    var body: some View {
        ZStack {
            // Base gradient
            RadialGradient(
                gradient: Gradient(colors: [
                    // Color(red: 137/255, green: 181/255, blue: 170/255), // Sage green
                    // Color(red:  30/255, green: 115/255, blue: 191/255), // Deep blue
                    // Color(red: 107/255, green: 183/255, blue: 208/255), // Light blue
                    // Color(red: 203/255, green: 170/255, blue: 128/255) // Warm beige
                    // Color(red: 165/255, green: 192/255, blue: 219/255)
                    Color(red: 165/255, green: 211/255, blue: 219/255)


                    // Color(red: 0.4, green: 0.6, blue: 1.0),      // Light blue center
                    // Color(red: 0.2, green: 0.4, blue: 0.9),      // Medium blue
                    // Color(red: 0.6, green: 0.4, blue: 0.9),      // Purple
                    // Color(red: 0.8, green: 0.6, blue: 0.4)       // Sandy bottom
                ]),
                center: .center,
                startRadius: 50,
                endRadius: 500
            )
            
            // Noise overlay for grain effect
            NoiseOverlay()
                .blendMode(.overlay)
                .opacity(0.3)
        }
        .ignoresSafeArea()
    }
}

a5d3db

// Color(#89b5aa)  // Sage green
// Color(#1e73bf)  // Deep blue
// Color(#6bb7d0)  // Light blue
// Color(#cbaa80)  // Warm beige

struct NoiseOverlay: View {
    var body: some View {
        GeometryReader { geometry in
            if let noiseImage = generateNoiseImage(
                size: CGSize(
                    width: geometry.size.width,
                    height: geometry.size.height
                )
            ) {
                Image(uiImage: noiseImage)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            }
        }
    }
    
    private func generateNoiseImage(size: CGSize) -> UIImage? {
        let context = CIContext()
        let filter = CIFilter.randomGenerator()
        
        guard let outputImage = filter.outputImage else { return nil }
        
        // Create a cropped version of the noise
        let croppedImage = outputImage.cropped(to: CGRect(origin: .zero, size: size))
        
        // Convert to grayscale and adjust intensity
        let grayscaleFilter = CIFilter.colorMonochrome()
        grayscaleFilter.inputImage = croppedImage
        grayscaleFilter.color = CIColor.white
        grayscaleFilter.intensity = 1.0
        
        guard let grayscaleOutput = grayscaleFilter.outputImage,
              let cgImage = context.createCGImage(grayscaleOutput, from: grayscaleOutput.extent) else {
            return nil
        }
        
        return UIImage(cgImage: cgImage)
    }
}
