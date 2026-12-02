import SwiftUI

/// Avviso di iPhone con i pulsanti grigi e quello per rinunciare in rosso.
/// È UIKit perché l'avviso di SwiftUI non permette colori diversi e con il rosso aggiunge un terzo pulsante.
struct CalendarPrompt: UIViewControllerRepresentable {
    @Binding var isPresented: Bool
    let onAdd: () -> Void

    func makeUIViewController(context: Context) -> UIViewController {
        UIViewController()
    }

    func updateUIViewController(_ controller: UIViewController, context: Context) {
        guard isPresented, controller.presentedViewController == nil else { return }
        let alert = UIAlertController(title: String(localized: "Posto prenotato!"),
                                      message: String(localized: "Vuoi aggiungere l'evento al calendario del telefono?"),
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: String(localized: "Aggiungi al calendario"), style: .default) { _ in
            isPresented = false
            onAdd()
        })
        alert.addAction(UIAlertAction(title: String(localized: "Non ora"), style: .destructive) { _ in
            isPresented = false
        })
        controller.present(alert, animated: true)
    }
}
