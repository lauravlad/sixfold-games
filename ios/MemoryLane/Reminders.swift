import Foundation
import UserNotifications

/// Daily "your challenge is ready" notes. Each time the home screen shows, the page sends the chosen
/// hour and whether today's challenge is finished, and the next two weeks of reminders are rebuilt.
/// A finished day gets no reminder, and reminders stop by themselves if the app isn't opened for a while.
enum Reminders {
    private static let days = 14
    private static let messages = [
        "Today’s outings are ready. A gentle 15 minutes down Memory Lane.",
        "Three new outings are waiting for you today.",
        "Time for today’s walk down Memory Lane.",
        "Your daily challenge is ready whenever you are.",
    ]

    static func schedule(hour: Int?, doneToday: Bool, onDenied: @escaping (Bool) -> Void) {
        let center = UNUserNotificationCenter.current()
        guard let hour else {
            center.removeAllPendingNotificationRequests()
            return
        }
        center.requestAuthorization(options: [.alert, .sound]) { granted, _ in
            guard granted else {
                center.removeAllPendingNotificationRequests()
                DispatchQueue.main.async { onDenied(true) }
                return
            }
            center.removeAllPendingNotificationRequests()
            let cal = Calendar.current
            let now = Date()
            for offset in 0..<days {
                guard let day = cal.date(byAdding: .day, value: offset, to: cal.startOfDay(for: now)),
                      let fire = cal.date(bySettingHour: hour, minute: 0, second: 0, of: day) else { continue }
                if offset == 0 && (doneToday || fire <= now) { continue }
                let content = UNMutableNotificationContent()
                content.title = "Memory Lane"
                content.body = messages[cal.ordinality(of: .day, in: .year, for: day).map { $0 % messages.count } ?? 0]
                content.sound = .default
                let parts = cal.dateComponents([.year, .month, .day, .hour, .minute], from: fire)
                let trigger = UNCalendarNotificationTrigger(dateMatching: parts, repeats: false)
                center.add(UNNotificationRequest(identifier: "lane-\(offset)", content: content, trigger: trigger))
            }
        }
    }
}
