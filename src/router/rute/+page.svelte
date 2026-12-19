<script>
	import RouteForm from '#lib/components/rute/RouteForm.svelte';
	import RouteMap from '#lib/components/rute/RouteMap.svelte';
	import PageBanner from '#lib/components/layout/PageBanner.svelte';
</script>

<div class="space-y-6">
	<PageBanner
		title="Susun Rute Budaya"
		subtitle="Rencanakan perjalanan eksplorasi budaya dan sejarah Minangkabau sesuai durasi yang kamu inginkan."
		badge="Rekomendasi rute berbantuan AI"
	/>
	<RouteForm />
	<RouteMap />
</div>