import CoreLocation
import SwiftUI

struct DailyWeather {
    let symbol: String
    let description: String

    init?(code: Int) {
        switch code {
        case 0, 1: (symbol, description) = ("sun.max", "Sunny")
        case 2: (symbol, description) = ("cloud.sun", "Partly cloudy")
        case 3: (symbol, description) = ("cloud", "Overcast")
        case 45, 48: (symbol, description) = ("cloud.fog", "Fog")
        case 51, 53, 55: (symbol, description) = ("cloud.drizzle", "Drizzle")
        case 56, 57, 66, 67: (symbol, description) = ("cloud.sleet", "Freezing rain")
        case 61, 63, 65, 80, 81, 82: (symbol, description) = ("cloud.rain", "Rain")
        case 71, 73, 75, 77, 85, 86: (symbol, description) = ("cloud.snow", "Snow")
        case 95, 96, 99: (symbol, description) = ("cloud.bolt.rain", "Thunderstorms")
        default: return nil
        }
    }

    static func requestURL(latitude: Double, longitude: Double) -> URL? {
        guard (-90...90).contains(latitude), (-180...180).contains(longitude) else { return nil }
        var url = URLComponents(string: "https://api.open-meteo.com/v1/forecast")
        url?.queryItems = [
            URLQueryItem(name: "latitude", value: String((latitude * 10).rounded() / 10)),
            URLQueryItem(name: "longitude", value: String((longitude * 10).rounded() / 10)),
            URLQueryItem(name: "daily", value: "weather_code"),
            URLQueryItem(name: "forecast_days", value: "1"),
            URLQueryItem(name: "timezone", value: "auto")
        ]
        return url?.url
    }

    static func decode(_ data: Data) throws -> DailyWeather? {
        struct Forecast: Decodable {
            struct Daily: Decodable { let weather_code: [Int?] }
            let daily: Daily
        }
        let daily = try JSONDecoder().decode(Forecast.self, from: data).daily
        guard let first = daily.weather_code.first, let code = first else { return nil }
        return DailyWeather(code: code)
    }
}

@MainActor @Observable
final class WeatherPreference: NSObject, CLLocationManagerDelegate {
    private(set) var today: DailyWeather?
    private(set) var enabled = false
    private(set) var denied = false
    private var key = ""
    private var manager: CLLocationManager?
    private var download: Task<Void, Never>?
    private var lastAttempt: Date?
    private var active = false

    func update(viewer: String, active: Bool) {
        let next = "curio.weather." + viewer
        if key != next {
            clear()
            key = next
            enabled = !viewer.isEmpty && UserDefaults.standard.bool(forKey: key)
            denied = false
        }
        self.active = active
        if !active {
            if download != nil { lastAttempt = nil }
            download?.cancel()
            download = nil
            manager?.delegate = nil
            manager = nil
        } else if enabled {
            refresh()
        }
    }

    func setEnabled(_ value: Bool) {
        enabled = value
        UserDefaults.standard.set(value, forKey: key)
        if value { refresh() } else { clear() }
    }

    private func clear() {
        manager?.delegate = nil
        manager = nil
        download?.cancel()
        download = nil
        today = nil
        lastAttempt = nil
    }

    func refresh() {
        guard active, enabled else { return }
        if let manager {
            check(manager)
            return
        }
        let location = CLLocationManager()
        manager = location
        location.desiredAccuracy = kCLLocationAccuracyReduced
        location.delegate = self
        // Core Location calls locationManagerDidChangeAuthorization on creation.
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        check(manager)
    }

    private func check(_ manager: CLLocationManager) {
        guard active, enabled, manager === self.manager else { return }
        switch manager.authorizationStatus {
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        case .authorizedAlways, .authorizedWhenInUse:
            denied = false
            if let lastAttempt, Calendar.current.isDateInToday(lastAttempt),
               Date().timeIntervalSince(lastAttempt) < (today == nil ? 300 : 3600) { return }
            today = nil
            lastAttempt = Date()
            manager.requestLocation()
        default:
            denied = true
            setEnabled(false)
        }
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        if manager === self.manager { today = nil }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard manager === self.manager, active, enabled, download == nil,
              [.authorizedAlways, .authorizedWhenInUse].contains(manager.authorizationStatus),
              let point = locations.last, point.horizontalAccuracy >= 0,
              let url = DailyWeather.requestURL(latitude: point.coordinate.latitude,
                                                longitude: point.coordinate.longitude) else { return }
        download = Task { [weak self] in
            let session = URLSession(configuration: .ephemeral)
            defer {
                session.finishTasksAndInvalidate()
                if !Task.isCancelled { self?.download = nil }
            }
            do {
                let (data, response) = try await session.data(for: URLRequest(url: url, timeoutInterval: 12))
                guard (response as? HTTPURLResponse)?.statusCode == 200, !Task.isCancelled,
                      self?.enabled == true, self?.manager === manager else { return }
                self?.today = try DailyWeather.decode(data)
            } catch { /* No placeholder or blocking alert on forecast failure. */ }
        }
    }
}

struct WeatherSettings: View {
    @Environment(WeatherPreference.self) private var weather
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Toggle("Share approximate location", isOn: Binding(
                        get: { weather.enabled }, set: { weather.setEnabled($0) }
                    ))
                    if weather.denied, let settings = URL(string: UIApplication.openSettingsURLString) {
                        Link("Allow location in Settings", destination: settings)
                    }
                } footer: {
                    Text("Show today’s forecast beside Stay Curious. Curio sends coordinates rounded to 0.1° to Open-Meteo while the app is open. Your location is not added to journals or shared with followers.")
                }
                Link("Weather data by Open-Meteo", destination: URL(string: "https://open-meteo.com/")!)
            }
            .curioNavigationTitle("Local weather")
            .toolbar { Button("Done") { dismiss() } }
        }
        .presentationDetents([.medium, .large])
    }
}
