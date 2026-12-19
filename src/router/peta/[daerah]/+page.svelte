<script>
	import RegionHeader from '#lib/components/daerah/RegionHeader.svelte';
	import SummaryCard from '#lib/components/daerah/SummaryCard.svelte';
	import CategoryFilter from '#lib/components/daerah/CategoryFilter.svelte';
	import PlaceCard from '#lib/components/daerah/PlaceCard.svelte';
	import RegionMap from '#lib/components/peta/RegionMap.svelte';

	let { data } = $props();
</script>

<div class="space-y-6">
	<RegionHeader region={data.region} />
	<div class="grid gap-4 lg:grid-cols-[minmax(0,1fr)_18rem]">
		{#key data.region.slug}
			<RegionMap
				regions={[data.region]}
				selectedRegion={data.region}
				places={data.places}
			/>
		{/key}
		<SummaryCard region={data.region} />
	</div>
	<CategoryFilter active={data.activeCategory} />
	<div class="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
		{#each data.places as place (place.slug)}
			<PlaceCard {place} regionSlug={data.region.slug} />
		{/each}
	</div>
</div>
