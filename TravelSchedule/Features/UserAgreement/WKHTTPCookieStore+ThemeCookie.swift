//
//  WKHTTPCookieStore+ThemeCookie.swift
//  TravelSchedule
//

import WebKit

extension WKHTTPCookieStore {
    func setThemeCookie(_ cookie: HTTPCookie) async {
        await withCheckedContinuation { continuation in
            setCookie(cookie) {
                continuation.resume()
            }
        }
    }
}
