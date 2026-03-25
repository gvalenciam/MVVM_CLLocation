import Combine
import CoreLocation

final class LocationService: NSObject {
    private let locationManager = CLLocationManager()
    private var authorizationStatus = CLAuthorizationStatus.notDetermined
    @Published var location: LocationModel?

    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
    }

    func requestPermission() {
        authorized() ? locationManager.startUpdatingLocation() : locationManager.requestWhenInUseAuthorization()
    }
}

extension LocationService: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        authorizationStatus = manager.authorizationStatus
        authorized() ? manager.startUpdatingLocation() : manager.stopUpdatingLocation()
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let lastLocation = locations.last else {
            return
        }

        location = LocationModel(latitude: lastLocation.coordinate.latitude,
                                 longitude: lastLocation.coordinate.longitude)
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Error: \(error.localizedDescription)")
    }
}

private extension LocationService {
    func authorized() -> Bool {
        switch authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            true
        default:
            false
        }
    }
}
