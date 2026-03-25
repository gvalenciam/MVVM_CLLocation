import Combine
import CoreLocation

final class LocationViewModel: ObservableObject {
    @Published var location: LocationModel?

    private let service = LocationService()
    private var cancellables = Set<AnyCancellable>()

    deinit {
        cancellables.removeAll()
    }

    init() {
        suscribeToLocationService()
    }
    
    func requestPermission() {
        service.requestPermission()
    }
}

private extension LocationViewModel {
    func suscribeToLocationService() {
        service.$location
            .receive(on: DispatchQueue.main)
            .sink { [weak self] lastLocation in
                self?.location = lastLocation
            }
            .store(in: &cancellables)
    }
}
