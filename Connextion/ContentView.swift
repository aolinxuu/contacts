import SwiftUI
// import CoreImage.CIFilterBuiltins

// struct Person: Identifiable {
//     let id = UUID()
//     let initials: String
//     let name: String
//     let status: String
//     let location: String
//     let blurb: String
//     let baseColor: Color
// }

struct ContentView: View {
    // @State private var people: [Person] = [
    //     .init(initials: "AX", name: "Aolin Xu", status: "Active",
    //           location: "Sydney, Australia", blurb: "Life • laugh • love",
    //           baseColor: Color(hue: 0.65, saturation: 0.8, brightness: 0.9))
    // ]
    // @State private var selectedID: UUID? = nil

    let person: Person = .init(initials: "AX", name: "Aolin Xu", status: "Active",
                              location: "Sydney, Australia", blurb: "Life • laugh • love",
                              baseColor: Color(hue: 0.65, saturation: 0.8, brightness: 0.9))

    var body: some View {
        ZStack {
            GrainyGradientView()
            .ignoresSafeArea() 
            CircleNode(
                person: person,
            )
        }
        // .background(GrainyGradientView().ignoresSafeArea())
        // // .GrainyGradientView()
        // .padding(40)
        // .frame(maxHeight: .infinity, alignment: .bottom)
        // .padding(.bottom, 60)
    }
}

struct CircleNode: View {
    let person: Person
    @Binding var isSelected: Bool

    private let baseSize: CGFloat = 100
    private let expandedSize: CGFloat = 180

    var body: some View {
        let size = isSelected ? expandedSize : baseSize
        ZStack {
            // Circle
            ZStack {
                Circle().fill(person.baseColor)
                Circle().fill(.ultraThinMaterial)
                    .overlay(Circle().strokeBorder(.white.opacity(0.9), lineWidth: 0.5))
                    .overlay(
                        LinearGradient(
                            gradient: Gradient(stops: [
                                .init(color: .white.opacity(0.35), location: 0.0),
                                .init(color: .white.opacity(0.0),  location: 0.7)
                            ]),
                            startPoint: .topLeading, endPoint: .bottomTrailing
                        )
                        .clipShape(Circle())
                    )
                Text(person.initials).font(.headline).foregroundColor(.white)
            }
            .frame(width: size, height: size)
            .scaleEffect(isSelected ? 1.0 : 1.0)
            .shadow(radius: isSelected ? 10 : 3)

            // Info chips around the circle (only when selected)
            if isSelected {
                InfoRing(size: expandedSize, person: person)
                    .transition(.opacity.combined(with: .scale))
            }
        }
        .animation(.spring(response: 0.35, dampingFraction: 0.82), value: isSelected)
        .onTapGesture { isSelected.toggle() }
    }
}

// struct InfoRing: View {
//     let size: CGFloat
//     let person: Person

//     var body: some View {
//         let r = size * 0.85    // ring radius
//         ZStack {
//             chip(person.name)
//                 .offset(polar(r, angle: .degrees(-90)))   // top
//             chip("🟢 \(person.status)")
//                 .offset(polar(r, angle: .degrees(-150)))  // top-left
//             chip("📍 \(person.location)")
//                 .offset(polar(r, angle: .degrees(-30)))   // top-right
//             chip(person.blurb)
//                 .offset(polar(r, angle: .degrees(40)))    // right-lower
//             chip("Message • Pin • More")
//                 .offset(polar(r, angle: .degrees(180)))   // left
//         }
//     }

//     // func chip(_ text: String) -> some View {
//     //     Text(text)
//     //         .font(.system(size: 12, weight: .semibold))
//     //         .foregroundColor(.primary)
//     //         .padding(.horizontal, 10).padding(.vertical, 6)
//     //         .background(.ultraThinMaterial, in: Capsule())
//     //         .overlay(Capsule().stroke(.white.opacity(0.6), lineWidth: 0.5))
//     //         .shadow(radius: 2)
//     // }

//     // // Convert polar → Cartesian
//     // func polar(_ radius: CGFloat, angle: Angle) -> CGSize {
//     //     let x = radius * CGFloat(cos(angle.radians))
//     //     let y = radius * CGFloat(sin(angle.radians))
//     //     return CGSize(width: x, height: y)
//     // }
// }

#Preview { ContentView() }
