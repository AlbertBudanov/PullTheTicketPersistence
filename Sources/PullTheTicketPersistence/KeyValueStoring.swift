import Foundation

public protocol KeyValueStoring: AnyObject {
    func data(forKey defaultName: String) -> Data?
    func set(_ value: Any?, forKey defaultName: String)
    func bool(forKey defaultName: String) -> Bool
    func removeObject(forKey defaultName: String)
    func synchronize() -> Bool
}

extension UserDefaults: KeyValueStoring {}

public enum AppStorageKeys {
    public static let tickets = "savedTickets"
    public static let themes = "savedThemes"
    public static let statistics = "testStatistics"
    public static let hasSeenOnboarding = "hasSeenOnboarding"
    public static let isDarkMode = "isDarkMode"
}
