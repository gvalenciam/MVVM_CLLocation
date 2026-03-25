import SwiftUI

struct LocationView: View {
    @StateObject private var viewModel = LocationViewModel()
    
    var body: some View {
        VStack {
            location(viewModel.location)
        }
        .onAppear {
            viewModel.requestPermission()
        }
    }

    @ViewBuilder
    func location(_ location: LocationModel?) -> some View {
        if let location = viewModel.location {
            VStack {
                Text("Latitude: \(location.latitude)")
                Text("Longitude: \(location.longitude)")
            }
        } else {
            Text("No location")
        }
    }
}
