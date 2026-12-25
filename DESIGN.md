# Design

## Keeping updates in order

Status updates go into one FIFO queue (`SyncQueue`) stored in Hive CE (`pending_queue`). The queue saves each update to disk before starting any HTTP call and ignores rapid duplicate taps for the same transition.

The worker sends only the head item at a time, so two steps for one order (`picked_up`, then `delivered`) always leave in order. Each item gets a random 128-bit `Idempotency-Key` when queued and reuses it across retries and restarts. If a response drops after the server commits, the server replays the saved reply for that key. On a `409` conflict (`cancelled` or `reassigned`), the queue drops that item and any later queued updates for the same order, passes the server state back to `OrdersCubit` to update the UI and hydrated cache, shows the message, and moves on.

## Wrong device clock

Send order comes from queue position, and the server checks transitions against its own state and version, so a wrong clock cannot reorder updates. Retry waits use relative `Timer` durations. For `429 Retry-After`, the app reads integer seconds and falls back to local backoff if an HTTP date is in the past or more than 5 minutes ahead.

Local time still drives the 60-second resume check against `lastSyncedAt`. A backward clock jump can delay auto-refresh until pull-to-refresh; in production I would use a monotonic timer or server `Date` offset.

## Battery and data

The app avoids polling and skips queue flushes while `connectivity_plus` reports offline. Sync runs on taps, reconnects, resume, and retry timers. Failed posts back off 1s to 30s with +/-25% jitter and keep active `Retry-After` waits (`dio_smart_retry` retries transient `GET` reads separately).

`PagedListView` loads 50 items per cursor, shares in-flight fetches, and discards stale pages after a refresh. `HydratedCubit` caches loaded orders, and fixed-height rows with `BlocSelector` isolate single-order rebuilds.

## Scaling to 100,000 partners

The server would move to stateless instances on Postgres with a unique `(partner_id, idempotency_key)` constraint (or Redis TTL) and version checks. On mobile, I would move the cache to SQLite, add delta sync (`updatedSince`), run per-order queue lanes, and add WorkManager/BGTaskScheduler sync.

## Production monitoring

Through `Logger.addLogListener` and backend metrics, I would track queue depth (p95/max), tap-to-confirmed latency, and items stuck over 15 minutes. I would also alert on 5xx/429 spikes, idempotency replays, 409 conflicts, and local write errors.
