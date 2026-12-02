import SwiftUI

/// Una sedia vista dall'alto, con lo schienale in alto.
struct ChairView: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24).fill(Color(red: 0.85, green: 0.71, blue: 0.54))
                .frame(width: 80, height: 104)
                .shadow(color: .black.opacity(0.18), radius: 7, y: 5).position(x: 60, y: 94)
            RoundedRectangle(cornerRadius: 18).fill(Color(red: 0.95, green: 0.90, blue: 0.83))
                .frame(width: 60, height: 76).position(x: 60, y: 92)
            Capsule().fill(Color(red: 0.56, green: 0.37, blue: 0.22))
                .frame(width: 92, height: 20).position(x: 60, y: 38)
        }
        .frame(width: 120, height: 160)
    }
}
