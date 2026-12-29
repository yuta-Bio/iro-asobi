import SwiftUI

@main
struct IroAsobiApp: App {
    var body: some Scene {
        WindowGroup { ColorPlay() }
    }
}

struct ColorPlay: View {
    @State private var count = 0
    private let ink = Color(red: 0.15, green: 0.17, blue: 0.26)
    private let colors: [Color] = [
        Color(red: 0.95, green: 0.25, blue: 0.27),
        Color(red: 0.98, green: 0.48, blue: 0.09),
        Color(red: 1, green: 0.79, blue: 0.13),
        Color(red: 0.05, green: 0.65, blue: 0.44),
        Color(red: 0.16, green: 0.46, blue: 0.95),
        Color(red: 0.55, green: 0.32, blue: 0.89)
    ]
    private let names = ["あか", "オレンジ", "きいろ", "みどり", "あお", "むらさき"]
    private var index: Int { count % colors.count }

    var body: some View {
        ZStack {
            Color(red: 1, green: 0.98, blue: 0.94).ignoresSafeArea()
            GeometryReader { geo in
                let h = geo.size.height
                let d = min(340, min(geo.size.width * 0.69, h * 0.39))
                VStack(spacing: 0) {
                    Spacer()
                    Text("色あそび")
                        .font(.system(size: min(34, h * 0.052), weight: .heavy, design: .rounded))
                        .foregroundColor(ink)
                    Text("まるをタップしてね")
                        .font(.system(size: min(16, h * 0.032), weight: .medium))
                        .foregroundColor(ink.opacity(0.72))
                        .padding(.top, h * 0.012)
                    Spacer()
                    Button(action: { count += 1 }) {
                        ZStack {
                            Circle().fill(colors[index].opacity(0.16))
                                .frame(width: d * 1.1, height: d * 1.1)
                            Circle().fill(colors[index])
                            Circle().fill(Color.white.opacity(0.38))
                                .frame(width: d * 0.095, height: d * 0.095)
                                .offset(x: -d * 0.26, y: -d * 0.28)
                            Circle().fill(Color.white.opacity(0.38))
                                .frame(width: d * 0.04, height: d * 0.04)
                                .offset(x: -d * 0.33, y: -d * 0.19)
                            Text("\(count)")
                                .font(.system(size: d * 0.42, weight: .bold, design: .rounded))
                                .foregroundColor(index == 2 ? ink : Color.white)
                                .lineLimit(1).minimumScaleFactor(0.15)
                                .frame(width: d * 0.82)
                        }
                        .allowsHitTesting(false)
                        .frame(width: d, height: d)
                        .contentShape(Circle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("色を変える、\(names[index])、\(count)回")
                    Text(names[index])
                        .font(.system(size: min(28, h * 0.045), weight: .bold))
                        .foregroundColor(ink)
                        .padding(.top, h * 0.05)
                    HStack(spacing: 7) {
                        ForEach(0..<6, id: \.self) { i in
                            ZStack {
                                Circle().stroke(colors[i], lineWidth: 2)
                                    .opacity(i == index ? 1 : 0)
                                Circle().fill(colors[i]).frame(width: 14, height: 14)
                            }.frame(width: 22, height: 22)
                        }
                    }.padding(.top, h * 0.023).accessibilityHidden(true)
                    Spacer()
                    Button(action: { count = 0 }) {
                        Text("↺  リセット")
                            .font(.system(size: 17, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 174, height: min(54, h * 0.13))
                            .background(Capsule().fill(ink))
                    }.buttonStyle(.plain).accessibilityLabel("リセット")
                    Spacer()
                }.frame(width: geo.size.width, height: h)
            }
        }
    }
}
