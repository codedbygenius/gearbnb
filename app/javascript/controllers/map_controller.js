import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    markers: Array
  }

  connect() {
    // Check if Leaflet is loaded
    if (typeof L === 'undefined') {
      console.error('Leaflet not loaded')
      return
    }

    // Initialize map centered on Cape Town
    this.map = L.map(this.element).setView([-33.9249, 18.4241], 12)

    // Add OpenStreetMap tile layer
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
      attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors',
      maxZoom: 19
    }).addTo(this.map)

    // Add markers
    this.#addMarkersToMap()

    // Fit map to markers if multiple markers exist
    if (this.markersValue.length > 1) {
      this.#fitMapToMarkers()
    }
  }

  disconnect() {
    // Clean up map when controller disconnects
    if (this.map) {
      this.map.remove()
    }
  }

  #addMarkersToMap() {
    this.markersValue.forEach((marker) => {
      // Create custom icon (optional - uses default blue pin)
      const customIcon = L.icon({
        iconUrl: 'https://unpkg.com/leaflet@1.9.4/dist/images/marker-icon.png',
        iconRetinaUrl: 'https://unpkg.com/leaflet@1.9.4/dist/images/marker-icon-2x.png',
        shadowUrl: 'https://unpkg.com/leaflet@1.9.4/dist/images/marker-shadow.png',
        iconSize: [25, 41],
        iconAnchor: [12, 41],
        popupAnchor: [1, -34],
        shadowSize: [41, 41]
      })

      // Add marker with popup
      const leafletMarker = L.marker([marker.lat, marker.lng], { icon: customIcon })
        .addTo(this.map)

      // Add popup if info_window_html exists
      if (marker.info_window_html) {
        leafletMarker.bindPopup(marker.info_window_html)
      }
    })
  }

  #fitMapToMarkers() {
    // Create bounds from all markers
    const bounds = L.latLngBounds(
      this.markersValue.map(marker => [marker.lat, marker.lng])
    )

    // Fit map to show all markers
    this.map.fitBounds(bounds, { padding: [50, 50] })
  }
}

L.tileLayer('https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png', {
  attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors &copy; <a href="https://carto.com/attributions">CARTO</a>',
  maxZoom: 19
}).addTo(this.map)

// Watercolor tiles (artistic)
L.tileLayer('https://stamen-tiles-{s}.a.ssl.fastly.net/watercolor/{z}/{x}/{y}.jpg', {
  attribution: 'Map tiles by <a href="http://stamen.com">Stamen Design</a>, under <a href="http://creativecommons.org/licenses/by/3.0">CC BY 3.0</a>. Data by <a href="http://openstreetmap.org">OpenStreetMap</a>, under <a href="http://www.openstreetmap.org/copyright">ODbL</a>.',
  maxZoom: 16
}).addTo(this.map)

#addMarkersToMap() {
  // Custom RED icon for better visibility
  const customIcon = L.icon({
    iconUrl: 'https://raw.githubusercontent.com/pointhi/leaflet-color-markers/master/img/marker-icon-2x-red.png',
    shadowUrl: 'https://unpkg.com/leaflet@1.9.4/dist/images/marker-shadow.png',
    iconSize: [25, 41],
    iconAnchor: [12, 41],
    popupAnchor: [1, -34],
    shadowSize: [41, 41]
  })

  this.markersValue.forEach((marker) => {
    const leafletMarker = L.marker([marker.lat, marker.lng], { icon: customIcon })
      .addTo(this.map)

    if (marker.info_window_html) {
      leafletMarker.bindPopup(marker.info_window_html)
    }
  })
}

connect() {
  this.map = L.map(this.element).setView([-33.9249, 18.4241], 12)

  L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
    attribution: '&copy; OpenStreetMap contributors',
    maxZoom: 19
  }).addTo(this.map)

  // Create cluster group
  this.markerCluster = L.markerClusterGroup()

  this.#addMarkersToMap()

  // Add cluster to map
  this.map.addLayer(this.markerCluster)
}

#addMarkersToMap() {
  this.markersValue.forEach((marker) => {
    const leafletMarker = L.marker([marker.lat, marker.lng])

    if (marker.info_window_html) {
      leafletMarker.bindPopup(marker.info_window_html)
    }

    // Add to cluster instead of map
    this.markerCluster.addLayer(leafletMarker)
  })
}
