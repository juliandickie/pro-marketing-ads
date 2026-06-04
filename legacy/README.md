# Legacy

Archived components from the Creators Studio edition fork, kept rather than deleted.

## visual-designer.md (archived 2026-06-04)

The upstream visual-designer agent built banana prompts and generated images itself. The
Creators Studio edition moves image generation to a skill-level handoff, where ads-generate
invokes creators-studio's `/create-image generate` directly, so this agent is no longer
spawned. Its ad-compliance rules (brand-color lead, no-text constraint, per-platform copy
zones, 80-word cap) were extracted to `ads/references/ad-plate-constraints.md`. The file is
kept here for reference and history.
