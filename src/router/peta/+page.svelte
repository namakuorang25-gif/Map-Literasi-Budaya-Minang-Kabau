<script>
	import SumbarMap from '#lib/components/peta/SumbarMap.svelte';
	import RegionList from '#lib/components/peta/RegionList.svelte';

	let { data } = $props();
</script>

<div class="space-y-6">
	<header>
		<h1 class="text-2xl font-bold">Peta Literasi Budaya Sumatera Barat</h1>
		<p class="text-stone-600">Pilih salah satu dari {data.regions.length} kabupaten &amp; kota.</p>
	</header>
	<SumbarMap regions={data.regions} />
	<RegionList regions={data.regions} />
</div>
