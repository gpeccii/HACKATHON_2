import Foundation
import UserNotifications

/// Notifiche locali: solo con il permesso di iOS e il consenso nell'app. Senza, l'app funziona uguale.
@MainActor
enum Notifier {
    static var isAllowed: Bool { ConsentKey.isGranted(ConsentKey.notifications) }

    /// Chiede il permesso a iOS; restituisce se è stato concesso.
    static func requestPermission() async -> Bool {
        let granted = (try? await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge])) ?? false
        UserDefaults.standard.set(granted, forKey: ConsentKey.notifications)
        if granted { scheduleDailyCoffee() }
        return granted
    }

    static func revoke() {
        UserDefaults.standard.set(false, forKey: ConsentKey.notifications)
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }

    static func now(_ id: String, title: String, body: String) {
        guard isAllowed else { return }
        let content = content(title, body)
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        UNUserNotificationCenter.current().add(UNNotificationRequest(identifier: id, content: content, trigger: trigger))
    }

    /// Promemoria del posto: la sera prima alle 18 e due ore prima.
    static func remind(_ event: TableEvent, at slot: Date? = nil) {
        guard isAllowed else { return }
        let bring = switch event.requirement {
        case .aslInvitation: " Porta la lettera della ASL."
        case .doctorRequest: " Porta la richiesta del medico; a digiuno dalla sera prima."
        default: ""
        }
        let start = slot ?? event.date
        let calendar = Calendar.current
        var dates: [(String, Date)] = []
        if let dayBefore = calendar.date(byAdding: .day, value: -1, to: start),
           let evening = calendar.date(bySettingHour: 18, minute: 0, second: 0, of: dayBefore) {
            dates.append(("sera", evening))
        }
        dates.append(("prima", start.addingTimeInterval(-2 * 3600)))
        for (suffix, date) in dates where date > .now {
            let parts = calendar.dateComponents([.year, .month, .day, .hour, .minute], from: date)
            let trigger = UNCalendarNotificationTrigger(dateMatching: parts, repeats: false)
            let body = "\(event.title), \(start.formatted(.dateTime.weekday(.wide).hour().minute())). \(event.place).\(bring)"
            UNUserNotificationCenter.current().add(UNNotificationRequest(identifier: "posto-\(event.id)-\(suffix)", content: content("Il tuo posto a tavola", body), trigger: trigger))
        }
    }

    static func scheduleDailyCoffee() {
        let trigger = UNCalendarNotificationTrigger(dateMatching: DateComponents(hour: 8, minute: 0), repeats: true)
        UNUserNotificationCenter.current().add(UNNotificationRequest(identifier: "caffe-del-mattino", content: content("Caffè del Mattino ☕", "La domanda di oggi ti aspetta: un minuto, e sfidi le altre generazioni."), trigger: trigger))
    }

    private static func content(_ title: String, _ body: String) -> UNMutableNotificationContent {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        return content
    }
}
