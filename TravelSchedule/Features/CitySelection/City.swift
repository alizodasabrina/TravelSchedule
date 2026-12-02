//
//  City.swift
//  TravelSchedule
//

import Foundation

struct City: Identifiable, Hashable {
    let id = UUID()
    let title: String
    /// Код населённого пункта в системе Яндекс Расписаний (для реальных запросов к /search/).
    /// Заполнен только для городов, где код проверен живым запросом в спринте 18.
    let code: String?

    init(title: String, code: String? = nil) {
        self.title = title
        self.code = code
    }

    static let mock: [City] = [
        City(title: "Москва", code: "c146"),
        City(title: "Санкт Петербург", code: "c213"),
        City(title: "Сочи"),
        City(title: "Горный воздух"),
        City(title: "Краснодар"),
        City(title: "Казань"),
        City(title: "Омск"),
    ]
}
