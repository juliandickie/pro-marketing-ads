# Pro Marketing Ads - fork notes

This is a Creators Studio edition fork of AgriciDaniel's claude-ads. The only change from
upstream is the image generation provider. banana-claude is replaced by a runtime handoff to
the separate creators-studio plugin, which shares the same nanobanana-mcp engine.

- Upstream - AgriciDaniel/claude-ads
- Fork base - upstream main at commit 283d9d4 (the v1.7.x line, upstream plugin.json version 1.7.0)
- Fork version - 1.7.0-cs.1

## How the handoff works

ads-generate orchestrates generation at the skill level. For each ad plate it composes a
request from the campaign brief and the ad-plate constraints, then invokes creators-studio's
`/create-image generate`. creators-studio crafts the prompt and generates in its own context.

pro-marketing-ads keeps ad compliance (text suppression and copy-zone reservation) in
`ads/references/ad-plate-constraints.md`, because creators-studio renders text into finished
assets by default. The constraints are passed with every request so plates come back
overlay-ready.

The upstream visual-designer agent, which built prompts and generated images itself, is
retired to `legacy/`. Claude Code has no way for that agent to invoke another plugin's skill,
and it is no longer needed.

## What diverges from upstream

- `ads/references/image-providers.md` - creators-studio is the active provider, banana archived to the fallback section.

- `ads/references/ad-plate-constraints.md` - new, the ad-compliance rules ads-generate passes to creators-studio.

- `skills/ads-generate/SKILL.md` - Step 6 invokes `/create-image`, and the prerequisite, preset, and cost paths point at creators-studio.

- `skills/ads-photoshoot/SKILL.md` - the same provider, mode, and path swaps.

- `agents/creative-strategist.md`, `agents/format-adapter.md`, and the ancillary skills - provider-neutral wording, the creators-studio cost path, and retired-agent references repointed to ads-generate.

- `install.sh`, `install.ps1`, `requirements.txt` - check for creators-studio.

- `legacy/visual-designer.md` - the archived upstream agent.

- `.claude-plugin/plugin.json` - renamed to pro-marketing-ads.

- `README.md` - a fork banner on top, upstream body unchanged.

Everything else is byte-identical to upstream and fast-forwards cleanly.

### Deliberately left stale, to minimise sync divergence

These mention the old provider or the retired agent but are cosmetic or non-functional, so they
are left untouched to keep the diff and future conflicts minimal:

- The `<!-- Used by: ads-generate, visual-designer agent -->` comments in the `*-creative-specs.md` files.

- The `CLAUDE.md` repo-structure listing of `visual-designer.md`.

- `uninstall.sh` and `uninstall.ps1` still list `visual-designer` in their removal loop. Harmless, because the agent now lives in `legacy/` and is never installed, so the removal is a no-op.

- `CHANGELOG.md` history and the `research/` distribution docs, which record the past banana integration accurately.

## How sync works

`main` mirrors upstream and is never edited. The `pro-marketing-ads` branch carries the diff
and is what the catalog ships (it is also the GitHub default branch). To pull upstream
improvements, run `scripts/sync-upstream.sh`, which fetches upstream, fast-forwards main, and
rebases this branch on top. Conflicts only appear in the image files listed above.

## Resource paths

creators-studio stores presets at `~/.creators-studio/presets/` and the cost ledger at
`~/.creators-studio/costs.json`, auto-migrated from `~/.banana/` on first use, so users coming
from banana keep their presets and cost history.
