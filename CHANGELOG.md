## 0.2.0

* **Breaking:** `String.translate` now returns `String` instead of `String?`.
  When no language is resolved or the key has no translation, it returns the
  key itself rather than `null`. Code using `key.translate ?? fallback` still
  compiles (the `??` is now dead code) but shows the key instead of the
  fallback; pass the fallback text as the key or drop the `??`.

## 0.1.0

* **Breaking:** `initialize` now takes a `TranslateHubConfig(ownerId, token)`
  instead of an API key. The SDK builds the Firebase Storage URL from those two
  values and fetches the file directly over a single HTTP GET; the old
  `getPublicTranslations` Cloud Function call is removed.
* Added ETag revalidation (`If-None-Match` / `304 Not Modified`).
* Fixed the on-device cache lifetime, which was effectively 5 seconds; it is now
  3 days as intended.
* Revoked customers (dropped token → `403`) now fall back to cache or the
  bundled asset.

## 0.0.1

* Initial release.