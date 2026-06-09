# Travel&food

A mobile map discovery app for finding restaurants and landmarks in the Philippines. Built with Flutter, Google Maps, and the Foursquare Places API.

## Prerequisites

- Flutter SDK ^3.12
- A Google Cloud project with **Maps JavaScript API** enabled and billing set up
- A Foursquare developer account with a Places API key

## Setup

```bash
flutter pub get
```

### Google Maps API key

Already configured in these files (key: `AIzaSyBLRDHgU7PNBsv6Q44MCNtntAGl5BZ-7NY`):

- `android/app/src/main/AndroidManifest.xml`
- `ios/Runner/AppDelegate.swift`
- `web/index.html`

> If you use your own key, replace it in all three files above. Ensure **Maps JavaScript API** is enabled in the Google Cloud Console for web builds.

### Foursquare API key

A fallback key is embedded for development. To use your own:

```bash
flutter run --dart-define=FOURSQUARE_API_KEY=fsq_your_key_here
```

Or just run without it — the fallback key is used automatically:

```bash
flutter run
```

## How to Use

### Step-by-step Walkthrough

1. **Launch the app** — run `flutter run` in the project directory. The app opens to a full-screen Google Map centered on **Binondo, Manila** (the oldest Chinatown in the world).

2. **Explore the map** — you can pan, zoom, and scroll around the map to explore Manila and surrounding areas.

3. **Tap the marker** — a single red marker is placed at Binondo. Tap it to trigger the app's main feature.

4. **View nearby places** — a **bottom sheet** slides up from the bottom of the screen, covering 55% of the display. It automatically calls the Foursquare Places API using the marker's coordinates.

5. **Wait for results** — a spinning loader (`CircularProgressIndicator`) appears while the API fetches data. Results typically load within 1-3 seconds.

6. **Browse the list** — each entry in the scrollable list shows:
   - **Venue name** — the restaurant or landmark name
   - **Category** — e.g., "Filipino Restaurant" or "Historic Site"
   - **Distance** — how far it is from Binondo in kilometers (e.g., "0.8 km")

7. **Scroll for more** — the list scrolls naturally. Up to 20 places are returned per query.

8. **Dismiss the sheet** — swipe down on the bottom sheet or tap outside it to close it and return to the full map view.

9. **Repeat** — the marker can be tapped again anytime to re-fetch nearby spots.

## Running

```bash
flutter run                    # default device (uses embedded Foursquare key)
flutter run -d chrome          # web (Chrome)
flutter run -d edge            # web (Edge)
flutter run --dart-define=FOURSQUARE_API_KEY=your_key  # with custom key
```

## Architecture

```
lib/
  main.dart                           # App entry point
  app.dart                            # MaterialApp + tropical theme
  features/explore/
    data/
      models/place.dart               # Place model with JSON deserialization
      services/places_api_service.dart # Foursquare API client (HTTPS)
    presentation/
      screens/food_map_screen.dart     # GoogleMap + Binondo marker
      widgets/nearby_places_sheet.dart  # Modal bottom sheet with results
```

## Troubleshooting

| Error | Fix |
|-------|-----|
| `ApiNotActivatedMapError` | Enable **Maps JavaScript API** in Google Cloud Console |
| `FOURSQUARE_API_KEY not set` | Pass `--dart-define=FOURSQUARE_API_KEY=your_key` or use the fallback |
| Foursquare API 4xx/5xx | Verify your API key at https://foursquare.com/developers/ |

## Tech Stack

- **Flutter** — UI framework
- **google_maps_flutter** — map canvas
- **http** — networking
- **Foursquare Places API** — venue data
