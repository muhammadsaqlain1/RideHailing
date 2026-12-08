# RideNow – ride-hailing prototype (Flutter)

A prototype of the core ride-hailing flow (like Uber/Careem): login → pick a
route → choose a category → see fare/ETA → book → driver search → live
tracking → ride summary. Everything runs against an **in-app mock backend**
(REST + WebSocket), so no API keys or servers are needed.

## Setup

```bash
flutter pub get
dart run build_runner build      # generates freezed / json_serializable code
```
Requires Flutter 3.47+ / Dart 3.13+ (null-safe).

## Running

**Mock mode (default – no network, no keys):**
```bash
flutter run                      # USE_MOCK defaults to true
flutter run -d chrome
```
In mock mode the home screen has a flask icon opening **Demo controls** to
trigger every edge case (offline, 500s, timeouts, bad JSON, lost response,
driver cancel, stopped location updates, dropped WebSocket, latency).

**Real backend:**
```bash
flutter run \
  --dart-define=USE_MOCK=false \
  --dart-define=BASE_URL=https://api.example.com \
  --dart-define=WS_URL=wss://api.example.com/ws
```
No secrets are committed; all config comes from `--dart-define`
(`lib/core/config/env.dart`). `.env*`, keystores and `dart_defines.json` are
git-ignored.

## Tests
```bash
flutter analyze
flutter test
```
All tests run offline: the network, WebSocket and connectivity are mocked or
use the in-memory mock backend.

| Area | File(s) |
|---|---|
| Fare estimation | `test/features/booking/fare_calculator_test.dart` |
| Booking notifier (duplicate guard, same key on retry) | `test/features/booking/booking_notifier_test.dart` |
| Ride state machine + reducer (invalid / out-of-order events) | `test/features/ride/state_machine_test.dart` |
| Active-ride notifier (events, resync, stale, cancel, restore) | `test/features/ride/active_ride_notifier_test.dart` |
| API errors, timeouts, bad JSON, retry/backoff | `test/core/network_test.dart` |
| WebSocket service (parse, backoff, reconnect) | `test/services/websocket_service_test.dart` |
| Widget: fare/category selection, book double-tap | `test/features/booking/booking_screens_test.dart` |
| Widget: live tracking reacting to events, back button | `test/features/ride/tracking_screen_test.dart` |
| Widget: offline banner, app resume, restore | `test/core/app_shell_test.dart` |
| End-to-end against mock backend, every edge case | `test/integration/mock_backend_flow_test.dart` |

## Architecture

Clean Architecture, feature-first. Dependencies point inward:
presentation → domain ← data.

```
lib/
  core/        config/env, network (Dio, interceptors, error mapping), errors,
               theme/design tokens, widgets, map abstraction, router, storage
  features/
    auth/      domain · data · presentation   (mock login, token storage)
    booking/   domain · data · presentation   (estimate, create ride, places)
    ride/      domain · data · presentation   (state machine, tracking, summary)
  services/    websocket_service, connectivity_service, location_simulator
  mock/        MockRideEngine (REST + lifecycle simulator), Dio adapter,
               in-memory WebSocket channel, demo controls
  app.dart, main.dart
```

```
 Widgets ──▶ Riverpod notifiers ──▶ Use cases ──▶ Repository interfaces (domain)
                                                         ▲
                                       Repository impls ─┘ (data)
                                              │
                          Remote data sources (Dio + interceptors)
                                              │
                  ┌───────────────────────────┴──────────────┐
          real HTTP server                       MockHttpClientAdapter ─▶ MockRideEngine
                                                                              │
 WebSocket service ◀── real WebSocketChannel / MockWebSocketChannel ◀─────────┘ (events)
```

* **Domain** is pure Dart (entities, repository interfaces, use cases, state
  machine, reducer, fare calculator).
* **Data**: freezed/json DTOs, remote data sources, repository implementations.
* **Presentation**: screens + Riverpod notifiers; no business logic in widgets.
* **DI**: every repository/service is a Riverpod provider and can be
  overridden in tests.
* **Map**: screens use `RideMap` → `MapViewFactory`. The default is a
  `CustomPainter` mock; to use Google Maps implement `MapViewFactory` and
  override `mapViewFactoryProvider` – no screen changes.

### Why Riverpod
Providers give compile-safe DI, easy test overrides (`overrideWithValue`),
fine-grained rebuilds (`select`), and notifiers keep logic out of widgets.
Cross-cutting reactions (ride status → navigation, connectivity → retry) are
simple `ref.listen`s. Notifier code is plain Dart classes with explicit state.

## Mock backend API

All requests need `Authorization: Bearer <token>` (401 otherwise). Errors use
`{"error": {"code": "...", "message": "..."}}`. Field names are snake_case.

| Method | Endpoint | Notes |
|---|---|---|
| POST | `/api/rides/estimate` | Body `{pickup, destination}` (place: `id,name,address,lat,lng`) → `{estimates:[{category,fare,currency,eta_minutes,trip_minutes,distance_km}]}` for economy/comfort/xl. Retried on transient errors (read-only). |
| POST | `/api/rides` | Requires `Idempotency-Key`. Body `{pickup,destination,category}` → `201` ride. Same key again → `200` with the **same** ride (`Idempotency-Replayed: true`). `422` validation, `400` missing key. |
| GET | `/api/rides/{id}` | Ride: `id,status,pickup,destination,category,estimated_fare,currency,seq,driver?,driver_location?,eta_seconds?,final_fare?,distance_km?,duration_minutes?,cancel_reason?`. `404` unknown. |
| POST | `/api/rides/{id}/cancel` | `200` cancelled ride; **`409 ride_not_cancellable`** if already finished. Never auto-retried. |
| GET | `/api/drivers/nearby?lat=&lng=&category=` | `{drivers:[{id,name,rating,vehicle_model,plate,location}]}` |

Simulated failures (Demo controls / `MockControls`): latency, HTTP 500 ×N,
timeout ×N, malformed JSON ×N, offline, lost create-response, driver cancel,
location updates stopped, WebSocket drop.

Fare: `(base + perKm·km + perMin·min) × surge`, min fare per category, rounded
to 2 decimals (`FareCalculator`).

## WebSocket event schema

Mock URL: in-memory; real: `WS_URL/rides/{rideId}`. Every frame:

```json
{ "type": "...", "ride_id": "ride_1", "seq": 7,
  "ts": "2026-01-01T10:00:00Z", "data": { } }
```

| type | data |
|---|---|
| `driver_assigned` | `driver{id,name,rating,vehicle_model,plate}, lat, lng, eta_seconds` |
| `driver_location_update` | `lat, lng, eta_seconds` |
| `ride_status_update` | `status` (`searching`, `driver_arriving`, `in_progress`, `cancelled`, ...) |
| `ride_completed` | `final_fare, distance_km, duration_minutes` |
| `driver_cancelled` | `reason` |

`seq` increases by 1 per ride. Malformed/unknown frames are logged and dropped.

### Ride state machine
```
requested → searching → driverAssigned → driverArriving → inProgress → completed
 any active state → cancelled / failed;  driverAssigned|driverArriving → driverCancelled
```
Terminal: completed, cancelled, driverCancelled, failed (nothing may follow).
Defined once in `RideStateMachine`.

## How duplicate / inconsistent ride states are prevented

**Duplicate bookings** (three layers):
1. UI: the Book button is disabled/loading while submitting.
2. `BookingNotifier.book()` ignores calls while submitting or after success.
3. A client-generated `Idempotency-Key` is created once per booking attempt and
   re-sent on every retry (automatic Dio retry, manual "Retry", or auto-retry
   after reconnect). The server returns the same ride for a repeated key.

**Inconsistent ride state:**
* All updates go through `RideReducer`: events with `seq <=` current are
  dropped (duplicates/stale); invalid transitions are logged and ignored;
  events for terminal rides are ignored.
* A `seq` gap (missed events) triggers `GET /api/rides/{id}` instead of guessing.
* After a WebSocket reconnect, after app resume and after connectivity returns,
  the ride is re-synced from REST. The server snapshot is accepted only if its
  `seq` is not older than local state; terminal states are final.
* Cancel is blocked locally by the state machine; a server `409` is shown
  clearly and the ride is re-synced.

## Edge cases (all demonstrable via Demo controls, all covered by tests)

| # | Case | Handling |
|---|---|---|
| 1 | Internet lost during booking | Request fails (after backoff retries) → error banner "safe to retry"; offline banner; retry (manual or automatic on reconnect) reuses the **same key** → no duplicate. "Drop response of next booking" proves it: server created the ride, reply lost, retry returns the same ride. |
| 2 | Multiple Book taps | UI lock + notifier guard + idempotency key → one request. |
| 3 | Driver cancels after accepting | `driver_cancelled` → dedicated screen with reason, "Find another driver" (new request/new key) or home. |
| 4 | Location updates stop | After N s (`RideTuning.staleAfter`, 8 s) a "location unavailable" banner appears and REST polling starts (5 s); the marker keeps moving from REST; WS update clears it. |
| 5 | Background → foreground | `AppShell` lifecycle observer reconnects the WebSocket and refreshes the ride. |
| 6 | Unexpected API response | Mapped to `ParsingFailure`/`ServerFailure`/etc. with friendly text; error views with retry. |
| 7 | Cancel completed ride | Blocked by state machine; if our view is stale the server returns `409` which is displayed, then re-synced. |

The active ride id is stored in SharedPreferences and restored on launch
(`ActiveRideNotifier.restore`), which resumes tracking at the right screen.
Back button during a ride is blocked (`PopScope`) and offers to cancel; during
the trip it only explains the ride is in progress.

Networking: Dio with auth → retry (exponential backoff 0.4 s·2ⁿ, max 3) →
error-mapping interceptors. Only GET, read-only POSTs (estimate) and POSTs with
an Idempotency-Key are retried.

## Screenshots
_Placeholders – add your own._

| Home | Categories | Confirm | Searching |
|---|---|---|---|
| `docs/home.png` | `docs/categories.png` | `docs/confirm.png` | `docs/searching.png` |

| Driver assigned | Tracking | Summary | Offline |
|---|---|---|---|
| `docs/assigned.png` | `docs/tracking.png` | `docs/summary.png` | `docs/offline.png` |

## Known limitations & future work
* The mock server lives in memory: restarting the app clears its rides, so a
  restored ride id is dropped (404) in mock mode. Real backends persist rides.
* Mock map is a painter, not real tiles/routes; swap in Google Maps behind
  `MapViewFactory`. Route is a straight (curved) line, not road-snapped.
* Real WebSocket auth: browsers cannot set headers, so a production setup
  needs a token query param or subprotocol (not implemented).
* If a booking's outcome is unknown and the user changes category, a new key is
  used (server could hold an orphaned ride). A real system should expire
  unmatched requests or let the user check "my active ride" first.
* No payments, push notifications, i18n or accessibility audit; only a light
  theme; no persistence of ride history.
* Future: integration tests on device, background location, driver chat/call,
  surge pricing from the server, analytics/crash reporting.

## AI tools disclosure
This project was built with **Claude Code** (Anthropic's AI coding assistant).
Claude Code generated the code, tests and this documentation under human
direction and review. Please review it as you would any code before production
use.
