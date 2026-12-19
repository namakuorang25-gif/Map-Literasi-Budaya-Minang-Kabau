<script>
	let { regions = [] } = $props();
</script>

<ul class="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
	{#each regions as region (region.slug)}
		<li>
			<a
				href={`/peta/${region.slug}`}
				class="block rounded-lg border border-stone-200 bg-white p-4 hover:border-amber-600"
			>
				<p class="font-semibold text-stone-900">{region.name}</p>
				<p class="text-xs text-stone-500">{region.capital}</p>
			</a>
		</li>
	{/each}
</ul>
