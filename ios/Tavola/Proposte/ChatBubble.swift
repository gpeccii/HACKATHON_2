import SwiftUI

struct ChatBubble: View {
    let message: ChatMessage

    var body: some View {
        let isUser = message.role == .user
        HStack {
            if isUser { Spacer(minLength: 40) }
            Text(message.text)
                .font(.title3)
                .foregroundStyle(isUser ? .white : .primary)
                .padding(.horizontal, 18)
                .padding(.vertical, 12)
                .background(isUser ? AnyShapeStyle(Theme.accent.gradient) : AnyShapeStyle(.white), in: .rect(cornerRadius: 24))
                .shadow(color: .black.opacity(isUser ? 0 : 0.06), radius: 10, y: 4)
            if !isUser { Spacer(minLength: 40) }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel(Text(isUser ? "Tu: \(message.text)" : "Assistente: \(message.text)"))
    }
}
