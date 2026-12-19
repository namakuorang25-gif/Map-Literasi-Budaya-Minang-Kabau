<script>
	let { region } = $props();
</script>

<section class="rounded-xl border border-stone-200 bg-white p-5">
	<h2 class="text-sm font-semibold text-amber-800">Informasi singkat</h2>
	<p class="mt-3 text-base leading-7 text-stone-700">
		Pusat pemerintahan {region.name} berada di
		<strong>{region.capital}</strong>.
	</p>
</section>
