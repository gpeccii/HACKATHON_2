import MapKit
import SwiftUI

/// Mappa degli eventi: ogni evento è un'icona colorata; toccandola si apre la scheda.
/// La posizione attuale compare solo se chi usa l'app la chiede.
struct EventsMapView: View {
    @Environment(\.openURL) private var openURL
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @AppStorage(ConsentKey.location) private var usesLocation = false
    let events: [TableEvent]
    let onSelect: (TableEvent) -> Void
    @State private var location = UserLocation()
    @State private var wantsCentering = false
    @State private var position = MapCameraPosition.region(MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 41.8597, longitude: 12.4845),
        span: MKCoordinateSpan(latitudeDelta: 0.014, longitudeDelta: 0.016)
    ))

    var body: some View {
        Map(position: $position) {
            if usesLocation {
                UserAnnotation()
            }
            ForEach(events) { event in
                Annotation(event.title, coordinate: event.coordinate, anchor: .bottom) {
                    Button { onSelect(event) } label: {
                        MapPin(event: event)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(Text("\(event.title), \(event.date.formatted(.dateTime.weekday(.wide).hour().minute()))"))
                }
            }
        }
        .tint(.blue)
        .mapStyle(.standard(pointsOfInterest: .excludingAll))
        .mapControls {
            MapCompass()
        }
        .overlay(alignment: .bottomTrailing) {
            Button("La mia posizione", systemImage: usesLocation ? "location.fill" : "location", action: showMyLocation)
                .labelStyle(.iconOnly)
                .font(.title2)
                .foregroundStyle(Theme.accent)
                .frame(width: Theme.controlHeight, height: Theme.controlHeight)
                .contentShape(.circle)
                .buttonStyle(.plain)
                .glassEffect(.regular.interactive(), in: .circle)
                .padding()
        }
        .task(id: usesLocation) {
            if usesLocation { await location.follow() }
        }
        .onChange(of: location.current) { _, _ in
            centerIfRequested()
        }
        .onChange(of: location.isDenied) { _, isDenied in
            if isDenied { usesLocation = false }
        }
        .alert("Posizione non disponibile", isPresented: $location.isDenied) {
            Button("Apri Impostazioni", action: openSettings)
            Button("Chiudi", role: .cancel) { }
        } message: {
            Text("Per vedere dove sei sulla mappa, consenti la posizione nelle Impostazioni. La mappa funziona anche senza.")
        }
    }

    private func showMyLocation() {
        wantsCentering = true
        usesLocation = true
        centerIfRequested()
    }

    private func centerIfRequested() {
        guard wantsCentering, let coordinate = location.current?.coordinate else { return }
        wantsCentering = false
        withAnimation(reduceMotion ? nil : .easeInOut) {
            position = .region(MKCoordinateRegion(center: coordinate, span: MKCoordinateSpan(latitudeDelta: 0.014, longitudeDelta: 0.016)))
        }
    }

    private func openSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) { openURL(url) }
    }
}
