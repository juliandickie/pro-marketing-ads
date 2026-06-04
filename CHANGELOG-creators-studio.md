# Pro Marketing Ads - fork changelog

Upstream changes are in CHANGELOG.md. This file records only the fork's divergence.

## 1.7.0-cs.1 - 2026-06-04

- Forked AgriciDaniel/claude-ads from upstream main at commit 283d9d4 (the v1.7.x line, upstream plugin.json version 1.7.0).

- Replaced banana-claude with a runtime, skill-level handoff to the creators-studio plugin for all ad image generation. ads-generate invokes `/create-image generate` per plate.

- Added `ads/references/ad-plate-constraints.md`, the ad-compliance rules (text suppression, copy-zone reservation, brand-color lead, 80-word cap) that ads-generate passes to creators-studio.

- Retired the upstream visual-designer agent to `legacy/`. It cannot invoke another plugin's skill and is no longer needed.

- Repointed presets and cost paths to `~/.creators-studio/`.

- Renamed the plugin to pro-marketing-ads.
