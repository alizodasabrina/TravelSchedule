//
//  String+ScheduleDate.swift
//  TravelSchedule
//

import Foundation

extension String {
    /// Время «HH:mm» в часовом поясе станции: из "2026-12-09T00:20:00+03:00" или "00:20:00".
    var scheduleTime: String? {
        guard let range = range(of: #"\d{2}:\d{2}"#, options: .regularExpression) else { return nil }
        return String(self[range])
    }

    var scheduleHour: Int? {
        scheduleTime.flatMap { Int($0.prefix(2)) }
    }

    /// День из "2026-12-09" или "2026-12-09T00:20:00+03:00".
    var scheduleDay: Date? {
        guard let range = range(of: #"\d{4}-\d{2}-\d{2}"#, options: .regularExpression) else { return nil }
        return ScheduleDateFormatters.day.date(from: String(self[range]))
    }
}

private enum ScheduleDateFormatters {
    static let day: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }()
}
