<script>
	let { active = null, onSelect } = $props();
	const categories = [
		{ slug: null, label: 'Semua' },
		{ slug: 'wisata', label: 'Wisata' },
		{ slug: 'budaya', label: 'Budaya' },
		{ slug: 'masjid', label: 'Masjid' },
		{ slug: 'sejarah', label: 'Sejarah' },
		{ slug: 'arsitektur', label: 'Arsitektur' },
		{ slug: 'kuliner', label: 'Kuliner' },
		{ slug: 'tradisi', label: 'Tradisi' },
		{ slug: 'kesenian', label: 'Kesenian' }
	];
</script>

<div class="flex flex-wrap gap-2">
	{#each categories as cat (cat.label)}
		<button
			type="button"
			aria-pressed={active === cat.slug}
			onclick={() => onSelect(cat.slug)}
			class={active === cat.slug
				? 'rounded-full border border-amber-800 bg-white px-3 py-1 text-sm font-semibold text-amber-900 shadow-sm focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-amber-800'
				: 'rounded-full border border-stone-300 bg-white px-3 py-1 text-sm text-stone-700 transition-colors hover:border-amber-700 active:bg-white focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-amber-800'}
		>
			{cat.label}
		</button>
	{/each}
</div>
