<script>
	import MediaTabs from '#lib/components/tempat/MediaTabs.svelte';
	import Attribution from '#lib/components/tempat/Attribution.svelte';
	import AskBar from '#lib/components/ai/AskBar.svelte';

	let { data } = $props();
</script>

<div class="space-y-6">
	<header>
		<p class="text-sm text-stone-500">{data.region.name}</p>
		<h1 class="text-2xl font-bold">{data.place.name}</h1>
		<p class="mt-2 text-stone-700">{data.place.summary}</p>
	</header>
	<MediaTabs place={data.place} />
	<Attribution text={data.place.attribution} />
	<AskBar regionSlug={data.region.slug} />
</div>
