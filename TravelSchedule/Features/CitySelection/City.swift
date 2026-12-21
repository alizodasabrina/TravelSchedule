//
//  City.swift
//  TravelSchedule
//

import Foundation

struct City: Identifiable, Hashable, Sendable {
    let id = UUID()
    let title: String
    /// Код населённого пункта в Яндекс Расписаниях — запасной вариант, если у станции нет кода.
    let code: String?

    init(title: String, code: String? = nil) {
        self.title = title
        self.code = code
    }
}
