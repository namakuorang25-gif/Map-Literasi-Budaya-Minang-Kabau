<script>
	import { resolve } from '$app/paths';
	let { place, regionSlug } = $props();
</script>

<a
	href={resolve(`/peta/${regionSlug}/${place.slug}`)}
	class="block rounded-xl border border-stone-200 bg-white p-4 hover:border-amber-600"
>
	<h3 class="font-semibold text-stone-900">{place.name}</h3>
	<p class="mt-1 text-sm text-stone-600">{place.summary}</p>
</a>
