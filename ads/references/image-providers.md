# Image Generation Providers

<!-- Updated: 2026-06-04 (Creators Studio edition) -->
<!-- Used by: ads-generate, ads-photoshoot -->

## Active Provider - creators-studio plugin

The creators-studio plugin is the active image generation provider. It is the Creative
Director over Google Gemini, sharing the same nanobanana-mcp engine, the same 5-component
prompt formula, and the same domain modes. pro-marketing-ads hands the creative prompt
craft and generation to creators-studio, and keeps ad compliance (text suppression and
copy-zone reservation) in its own layer.

### Prerequisites
- The creators-studio plugin installed
- nanobanana-mcp configured (run `/create-image setup` to wire it into settings.json and set the Google AI API key)
- No additional pip packages needed

### Creative Handoff (skill level)

ads-generate invokes creators-studio's `/create-image generate` for each ad plate. It passes
the subject and visual direction, brand colors and mood, the selected domain mode, the target
aspect ratio, and the ad-plate constraints from `ads/references/ad-plate-constraints.md`
(suppress all text, keep the platform copy zone clear for later overlay, lead with brand
colors, cap at 80 words). creators-studio crafts the optimized prompt in its own context and
generates through the engine below. ad compliance is enforced by passing those constraints,
because creators-studio renders text into finished assets by default.

### Engine Tools (shared with creators-studio, via nanobanana-mcp)

| Tool | Purpose | Key Parameters |
|------|---------|----------------|
| `set_aspect_ratio` | Configure ratio for next generation | ratio: "16:9", "1:1", "9:16", etc. |
| `gemini_generate_image` | Text-to-image generation | prompt: (string) |
| `gemini_edit_image` | Modify existing image | imagePath, prompt |

### Domain Modes for Ad Creative

| Mode | Use For | Ad Type |
|------|---------|---------|
| Product | E-commerce packshots, product ads | Shopping, PMax, Meta catalog |
| Editorial | Brand awareness, lifestyle campaigns | Meta Feed, YouTube, LinkedIn |
| Cinema | Dramatic storytelling, video thumbnails | YouTube, TikTok, Demand Gen |
| Portrait | People-centric ads, testimonials | Meta, LinkedIn, Google Display |
| UI/Web | App install ads, SaaS screenshots | Google UAC, Meta app install |
| Logo | Brand identity, favicon generation | All platforms (identity assets) |
| Landscape | Environment, travel, real estate | Google Display, YouTube |
| Infographic | Data-driven ads, comparison charts | LinkedIn, Google Display |
| Abstract | Background textures, patterns | All (supporting assets) |

### 5-Component Prompt Formula

creators-studio constructs optimized prompts using:
1. [SUBJECT]: Physical details, appearance, material
2. [ACTION]: What it's doing, pose, state
3. [LOCATION/CONTEXT]: Where, when, atmosphere
4. [COMPOSITION]: Camera angle, framing, perspective
5. [STYLE]: Camera/lens specs, lighting, brand voice mapped attributes

ads-generate supplies the brief inputs and the ad-plate constraints; creators-studio writes the prompt.

### Pricing (Gemini via the shared engine)

| Resolution | Cost/Image | Use Case |
|------------|-----------|----------|
| 512px | $0.020 | Quick drafts, concepts |
| 1K | $0.039 | Standard web assets |
| 2K (recommended) | $0.078 | Quality ad creatives |
| 4K | $0.156 | Print, hero images |
| Batch API | 50% off | Bulk campaign generation |

### Aspect Ratios (14 supported)

| Ratio | Dimensions | Platform Use |
|-------|-----------|-------------|
| 1:1 | 1080x1080 | Meta Feed, LinkedIn, Carousel |
| 4:5 | 1080x1350 | Meta Feed (preferred), Instagram |
| 9:16 | 1080x1920 | TikTok, Reels, Shorts, Stories |
| 16:9 | 1920x1080 | YouTube, Google Display, LinkedIn |
| 3:2 | 1200x800 | DSLR standard, photo prints |
| 2:3 | 800x1200 | Pinterest, posters |
| 21:9 | Cinematic | Ultra-wide banners |
| 4:1 | 1200x300 | Website banners |
| 1:4 | Vertical banner | Mobile banners |

Note: Gemini does not natively support 1.91:1. Use 16:9 and crop to 1200x628 for Google PMax/LinkedIn.

### Brand Presets

creators-studio stores brand presets at `~/.creators-studio/presets/NAME.json` (auto-migrated
from `~/.banana/` on first use, so presets carry over). The ads-generate skill creates a preset
from brand-profile.json before generation.

Preset schema:
- colors: array of hex values from brand DNA
- style: visual style description from brand aesthetic
- mood: mood keywords from brand voice
- default_ratio: "16:9" (or platform-specific)
- default_resolution: "2K"

### Cost Tracking

creators-studio logs all generations to `~/.creators-studio/costs.json` (auto-migrated from
`~/.banana/costs.json`). ads-generate reads this after generation and includes a cost summary
in generation-manifest.json.

---

## Fallback Providers

If creators-studio is not installed, these providers can be used directly via generate_image.py (deprecated).

### Archived - banana-claude (former upstream default)

banana-claude was the upstream default before this edition. It uses the same nanobanana-mcp
engine, with state under `~/.banana/`. Retained for reference and as a manual fallback. Not
required by pro-marketing-ads.

### OpenAI (gpt-image-1)
- Env: `OPENAI_API_KEY`
- Price: ~$0.040/image (1024x1024), ~$0.060 (1024x1536)
- Package: `openai>=1.75.0`

### Stability AI (stable-diffusion-3.5-large)
- Env: `STABILITY_API_KEY`
- Price: ~$0.065/image flat
- Package: `stability-sdk>=0.8.4`

### Replicate (FLUX.1 Pro)
- Env: `REPLICATE_API_TOKEN`
- Price: ~$0.055/image
- Package: `replicate>=1.0.4`

---

## Error Reference

| Error | Cause | Fix |
|-------|-------|-----|
| nanobanana-mcp not found | MCP not configured | Run `/create-image setup` |
| IMAGE_SAFETY | Safety filter triggered | Rephrase; use abstraction or artistic framing |
| 429 Too Many Requests | Rate limit | The engine auto-retries with exponential backoff |
| FAILED_PRECONDITION | Billing not enabled | Enable billing in Google AI Studio |

### Rate Limits (Gemini via the engine)

| Tier | RPM | Daily Images |
|------|-----|-------------|
| Free | 5-15 | 20-500 |
| Tier 1 (<$250 spend) | 150 | 1,500 |
| Tier 2 (>$250 spend) | 1,000+ | Unlimited |
