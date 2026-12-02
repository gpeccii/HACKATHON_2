import SwiftUI

/// Barra che si riempie in proporzione alla propria larghezza, con una tacca facoltativa.
struct ProportionBar: View {
    let value: Double
    let fill: AnyShapeStyle
    var height = 14.0
    var mark: Double?

    var body: some View {
        Capsule()
            .fill(Theme.line.opacity(0.6))
            .frame(height: height)
            .overlay {
                GeometryReader { proxy in
                    Capsule()
                        .fill(fill)
                        .frame(width: proxy.size.width * min(1, max(0, value)))
                    if let mark {
                        Rectangle()
                            .fill(Theme.ink)
                            .frame(width: 3, height: height + 10)
                            .position(x: proxy.size.width * min(1, max(0, mark)), y: height / 2)
                    }
                }
            }
    }
}
