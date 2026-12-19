<script>
	import RegionMap from '#lib/components/peta/RegionMap.svelte';
	import RegionList from '#lib/components/peta/RegionList.svelte';

	let { data } = $props();
</script>

<div
	class="peta-map-page grid min-h-0 min-w-0 flex-1 grid-cols-1 gap-4 lg:grid-cols-[18rem_minmax(0,1fr)] lg:gap-6"
>
	<aside
		class="order-2 min-h-0 min-w-0 overflow-hidden lg:order-1"
		aria-label="Daftar kabupaten dan kota"
	>
		<RegionList regions={data.regions} />
	</aside>

	<section
		class="order-1 min-h-0 min-w-0 lg:order-2"
		aria-label="Peta interaktif Sumatera Barat"
	>
		<RegionMap regions={data.regions} />
	</section>
</div>

<style>
	.peta-map-page {
		grid-template-rows: minmax(0, 1.2fr) minmax(0, 0.8fr);
	}

	@media (min-width: 64rem) {
		.peta-map-page {
			grid-template-rows: minmax(0, 1fr);
		}
	}
</style>
