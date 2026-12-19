<script>
  import StampBadge from "./StampBadge.svelte";
  import { getRegionLogo } from "#lib/utils/regionLogos.js";

  let {
    regions = [],
    stamps = [],
    selectedSlug = null,
    progressBySlug = {},
    onSelect = () => {},
  } = $props();
  let stampBySlug = $derived(
    new Map(stamps.map((stamp) => [stamp.regionSlug, stamp])),
  );

  function getProgress(slug) {
    const progress = Math.max(
      stampBySlug.get(slug)?.score ?? 0,
      progressBySlug[slug] ?? 0,
    );
    return Math.min(100, Math.max(0, progress));
  }
</script>

<div
  role="group"
  aria-label="Pilih kabupaten atau kota untuk mulai kuis"
  class="grid gap-3 sm:grid-cols-3 lg:grid-cols-4"
>
  {#each regions as region (region.slug)}
    <StampBadge
      label={region.name}
      logo={getRegionLogo(region.slug)}
      progress={getProgress(region.slug)}
      earned={stampBySlug.has(region.slug)}
      selected={selectedSlug === region.slug}
      onSelect={() => onSelect(region)}
    />
  {/each}
</div>
