import MapKit
import SwiftUI

/// Mappa del quartiere: ogni evento è un'icona colorata; toccandola si apre la scheda.
struct EventsMapView: View {
    let events: [TableEvent]
    let onSelect: (TableEvent) -> Void
    @State private var position = MapCameraPosition.region(MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 41.8597, longitude: 12.4845),
        span: MKCoordinateSpan(latitudeDelta: 0.014, longitudeDelta: 0.016)
    ))

    var body: some View {
        Map(position: $position) {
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
        .mapStyle(.standard(pointsOfInterest: .excludingAll))
        .mapControls {
            MapCompass()
        }
    }
}
