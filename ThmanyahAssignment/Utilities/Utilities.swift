//
//  Utility.swift
//  Qawafel
//
//  Created by Hossam Sherif on 5/5/21.
//

import Foundation
import UIKit

protocol UtilitiesProtocol: AnyObject {
    static func convertStringToDate(_ dateString: String, withFormat format: String) -> Date?
    static func convertDateToString(_ date: Date?, withFormat format: String, locale: Locale) -> String?
    static func formatDuration(_ seconds: Int) -> String
}


class Utilities: UtilitiesProtocol {
    private static let dateFormatter = DateFormatter()
    static let defaultDateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZZZZZ"

    class func convertStringToDate(_ dateString: String, withFormat format: String) -> Date? {
        dateFormatter.dateFormat = format
        if let date = dateFormatter.date(from: dateString) {
            return date
        }
        return nil
    }

    class func convertDateToString(_ date: Date?, withFormat format: String, locale: Locale) -> String? {
        guard let date = date else {
            return nil
        }
        dateFormatter.dateFormat = format
        dateFormatter.locale = locale
        return dateFormatter.string(from: date)
    }
    
    class func formatDuration(_ seconds: Int) -> String {
        let hours = seconds / 3600
        let minutes = (seconds % 3600) / 60
        
        if hours > 0 && minutes > 0 {
            return "\(hours)س \(minutes)د"
        } else if hours > 0 {
            return "\(hours)س"
        } else if minutes > 0 {
            return "\(minutes)د"
        } else {
            return "أقل من دقيقة"
        }
    }
}


extension Date {
    func timeAgoDisplay() -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        return formatter.localizedString(for: self, relativeTo: Date())
    }
}
