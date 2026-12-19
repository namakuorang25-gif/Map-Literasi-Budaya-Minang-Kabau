<script>
	import { resolve } from '$app/paths';
	let { region } = $props();
</script>

<header class="border-b border-stone-200 pb-4">
	<a href={resolve('/peta')} class="text-sm text-amber-700 hover:underline">&larr; Semua Daerah</a>
	<h1 class="mt-2 text-2xl font-bold text-stone-900">{region.name}</h1>
	<p class="text-sm text-stone-500">Ibu kota: {region.capital}</p>
</header>
