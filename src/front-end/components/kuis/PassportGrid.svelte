<script>
	import StampBadge from './StampBadge.svelte';

	let { regions = [], stamps = [] } = $props();
	let earnedSlugs = $derived(new Set(stamps.map((s) => s.regionSlug)));
</script>

<div class="grid gap-3 sm:grid-cols-3 lg:grid-cols-4">
	{#each regions as region (region.slug)}
		<StampBadge label={region.name} earned={earnedSlugs.has(region.slug)} />
	{/each}
</div>
