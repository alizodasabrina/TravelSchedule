//
//  City.swift
//  TravelSchedule
//

import Foundation

struct City: Identifiable, Hashable {
    let id = UUID()
    let title: String
    /// Код населённого пункта в Яндекс Расписаниях — запасной вариант, если у станции нет кода.
    let code: String?

    init(title: String, code: String? = nil) {
        self.title = title
        self.code = code
    }

    static let mock: [City] = [
        City(title: "Москва", code: "c213"),
        City(title: "Санкт Петербург", code: "c2"),
        City(title: "Сочи"),
        City(title: "Горный воздух"),
        City(title: "Краснодар"),
        City(title: "Казань"),
        City(title: "Омск"),
    ]
}
