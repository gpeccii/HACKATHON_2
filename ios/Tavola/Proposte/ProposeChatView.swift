import SwiftUI

/// Proporre un evento chiacchierando: la locandina si compone da sola mentre si risponde.
struct ProposeChatView: View {
    @Environment(TavolaStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @AppStorage(ConsentKey.ai) private var aiConsent = false
    @AppStorage(ConsentKey.showName) private var showName = false
    @AppStorage(ConsentKey.firstName) private var firstName = ""
    @State private var text = ""
    @State private var isSending = false
    @State private var sent = false

    private let ideas: [LocalizedStringResource] = ["Voglio giocare a carte", "Una camminata al parco", "Cucinare insieme", "Una cena tra vicini"]

    var body: some View {
        NavigationStack {
            Group {
                if !aiConsent {
                    AIConsentGate(isOn: $aiConsent)
                } else if sent {
                    ProposalSentView(onClose: close)
                } else {
                    conversation
                }
            }
            .background { MeshBackdrop(tint: .orange).ignoresSafeArea() }
            .navigationTitle("Proponi un evento")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Chiudi", action: close)
                }
            }
        }
    }

    private var conversation: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    ChatBubble(message: ChatMessage(role: .assistant, text: "Ciao! Cosa ti piacerebbe fare con i vicini? Raccontamelo, ti aiuto io a preparare la proposta."))
                    Label("Quello che scrivi lo legge un'IA. Non scrivere dati sulla salute.", systemImage: "info.circle")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    if store.chat.isEmpty {
                        IdeaChips(ideas: ideas, onPick: send)
                    }
                    ForEach(store.chat) { message in
                        ChatBubble(message: message)
                    }
                    if store.isThinking {
                        TypingIndicator()
                    }
                    if let draft = store.draft {
                        DraftCard(draft: draft, ready: store.draftReady)
                            .id("draft")
                    }
                    if store.draftReady {
                        SubmitBlock(showName: showName, firstName: firstName, isSending: isSending, onSubmit: submit)
                    }
                    PhoneAlternative()
                }
                .padding()
            }
            .onChange(of: store.chat.count) {
                withAnimation {
                    if store.draft != nil {
                        proxy.scrollTo("draft", anchor: .bottom)
                    } else if let last = store.chat.last?.id {
                        proxy.scrollTo(last, anchor: .bottom)
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                ChatComposer(text: $text, isBusy: store.isThinking, onSend: { send(text) })
            }
        }
    }

    private func send(_ message: String) {
        text = ""
        Task { await store.sendChat(message) }
    }

    private func submit() {
        isSending = true
        Task {
            sent = await store.submitProposal(showName: showName, firstName: firstName)
            isSending = false
        }
    }

    private func close() {
        dismiss()
    }
}
