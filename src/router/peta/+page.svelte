<script>
	import SumbarMap from '#lib/components/peta/SumbarMap.svelte';
	import RegionList from '#lib/components/peta/RegionList.svelte';
    import PageBanner from '#lib/components/layout/PageBanner.svelte';
	let { data } = $props();
</script>

<div class="space-y-6">
	<PageBanner
		title="Peta Literasi Budaya Sumatera Barat"
		subtitle="Pilih salah satu dari {data.regions.length} kabupaten & kota di Ranah Minang."
		badge="Ringkasan AI berbasis sumber aktif"
		stats={[
			{ value: String(data.regions.length), label: 'Daerah Budaya' },
			{ value: '120+', label: 'Situs Sejarah & Tradisi' }
		]}
	/>
	<SumbarMap regions={data.regions} />
	<RegionList regions={data.regions} />
</div>