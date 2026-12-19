<script>
	import RegionHeader from '#lib/components/daerah/RegionHeader.svelte';
	import SummaryCard from '#lib/components/daerah/SummaryCard.svelte';
	import CategoryFilter from '#lib/components/daerah/CategoryFilter.svelte';
	import PlaceCard from '#lib/components/daerah/PlaceCard.svelte';

	let { data } = $props();
</script>

<div class="space-y-6">
	<RegionHeader region={data.region} />
	<SummaryCard regionSlug={data.region.slug} />
	<CategoryFilter active={data.activeCategory} />
	<div class="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
		{#each data.places as place (place.slug)}
			<PlaceCard {place} regionSlug={data.region.slug} />
		{/each}
	</div>
</div>
