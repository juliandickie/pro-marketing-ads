# Ad Plate Constraints

<!-- Created: 2026-06-04 (Creators Studio edition) -->
<!-- Used by: ads-generate, when composing each /create-image request -->

Ad creatives are plates, not finished assets. The ad platform overlays the headline and the
call to action later, so the generated image must keep text out and keep the copy zone clear.
creators-studio renders text into finished assets by default, so ads-generate must pass these
constraints with every `/create-image generate` request. This is the ad compliance that stays
in pro-marketing-ads rather than in creators-studio.

## How ads-generate composes a request

For each brief, build the request to creators-studio from these parts, in order.

1. Lead with brand colors. Start with the background and accent, for example "deep #09090B background, #22C55E accent glow".

2. State the subject and action from the brief and brand-profile.json.

3. Name the domain mode (Product, Editorial, Cinema, Portrait, UI/Web, Logo, Landscape, Abstract, Infographic).

4. State the aspect ratio for the platform.

5. Append the no-text constraint, verbatim: ", no text, no labels, no readable words, no UI text, no data labels anywhere in image".

6. Append the platform copy-zone clause from the table below.

7. Append mood, for example ", [mood keywords] atmosphere, no [forbidden imagery]".

8. Cap the whole request at 80 words. Condense if needed, keeping composition, colors, shapes, and mood, dropping redundant adjectives.

## Cleanup rules

These apply to the request text before it is sent.

- Strip font names (Noto Serif, Inter, Helvetica, and so on). Named fonts cause hallucinated text.

- Replace any literal UI text with an abstraction. "dashboard showing keyword ranking" becomes "abstract dashboard silhouette with anonymous data".

- Frame exclusions positively. creators-studio and Gemini ignore "NO text" as a negative prompt, so the no-text constraint above is phrased as a description of a clean, text-free image.

## Platform copy zones

| Platform | Append to the request |
|----------|------------------------|
| TikTok (9:16) | ", active visual centered in middle 70%, top 15% and bottom 20% minimal" |
| Meta Feed (4:5) | ", primary visual in upper 65%, bottom 30% minimal for copy overlay" |
| LinkedIn (1:1) | ", centered composition with generous 20% margin all sides" |
| Google PMax | ", focal point left-center, right third lighter for text overlay" |
| YouTube (16:9) | ", main subject left-center, right 40% clean for copy overlay" |

## Example composed request

Input brief: SaaS pain-point hook for Meta Feed (4:5).

Composed request to `/create-image generate`:

"deep #09090B background, #22C55E accent glow, abstract SEO dashboard silhouette, anonymous rising data curve emerging from empty void, dark minimalist digital environment, UI/Web domain mode, 4:5 ratio, primary visual in upper 65%, bottom 30% minimal for copy overlay, cinematic low-key lighting, intelligent precise powerful atmosphere, no text, no labels, no readable words, no UI text, no data labels anywhere in image"
