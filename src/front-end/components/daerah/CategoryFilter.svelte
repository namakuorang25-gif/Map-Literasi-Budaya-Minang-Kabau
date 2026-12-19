<script>
	import { resolve } from '$app/paths';
	let { active = null } = $props();
	const categories = [
		{ slug: null, label: 'Semua' },
		{ slug: 'wisata', label: 'Wisata' },
		{ slug: 'budaya', label: 'Budaya' },
		{ slug: 'masjid', label: 'Masjid' },
		{ slug: 'sejarah', label: 'Sejarah' },
		{ slug: 'arsitektur', label: 'Arsitektur' },
		{ slug: 'kuliner', label: 'Kuliner' },
		{ slug: 'tradisi', label: 'Tradisi' }
	];
</script>

<div class="flex flex-wrap gap-2">
	{#each categories as cat (cat.label)}
		<a
			href={resolve(cat.slug ? `?kategori=${cat.slug}` : '?')}
			class={active === cat.slug
				? 'rounded-full bg-amber-700 px-3 py-1 text-sm text-white'
				: 'rounded-full border border-stone-300 bg-white px-3 py-1 text-sm text-stone-700'}
		>
			{cat.label}
		</a>
	{/each}
</div>
