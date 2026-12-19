<script>
	import RegionMap from '#lib/components/peta/RegionMap.svelte';
	import RegionList from '#lib/components/peta/RegionList.svelte';

	let { data } = $props();
</script>

<div
	class="grid min-w-0 grid-cols-1 gap-4 lg:grid-cols-[18rem_minmax(0,1fr)] lg:gap-6"
>
	<aside
		class="order-2 h-[22rem] min-w-0 lg:order-1 lg:sticky lg:top-24 lg:h-[calc(100vh-8rem)] lg:max-h-[52rem] lg:min-h-[32rem]"
		aria-label="Daftar kabupaten dan kota"
	>
		<RegionList regions={data.regions} />
	</aside>

	<section class="order-1 min-w-0 lg:order-2" aria-label="Peta interaktif Sumatera Barat">
		<RegionMap regions={data.regions} />
	</section>
</div>
