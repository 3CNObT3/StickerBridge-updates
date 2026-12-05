# StickerBridge-updates

Public, read-only **app-update host** for StickerBridge **direct** builds (no secrets here;
the signing key is never in this repo). See StickerBridge `REPO_UPDATE_SCHEMA.md`.

`UPDATE_JSON_URL = https://raw.githubusercontent.com/3CNObT3/StickerBridge-updates/main/version.json`

- `version.json` — schema-conformant: `versionCode` (strictly increasing int), `versionName`,
  `apkUrl` (https release asset, **same signing key**, `applicationId=dev.stickerbridge`),
  `sha256` (64-lowercase-hex of the exact APK; refused + cached APK deleted on mismatch),
  `minSdk=24`, `changelog`.
- `StickerBridge-0.2.1.apk` — signed `direct` release (also a GitHub Release asset).

Manual "Check for updates" only; no personal data; nothing logged. Update repo is separate from
sticker-pack rebuild.