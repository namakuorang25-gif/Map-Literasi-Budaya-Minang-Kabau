<script>
	import AiBadge from '#lib/components/ai/AiBadge.svelte';
	import ModeTabs from '#lib/components/ai/ModeTabs.svelte';

	let { regionSlug } = $props();
	let mode = $state('umum');
</script>

<section class="rounded-xl border border-stone-200 bg-white p-4">
	<div class="flex flex-wrap items-center justify-between gap-2">
		<AiBadge />
		<ModeTabs bind:active={mode} />
	</div>
	<p class="mt-3 text-sm text-stone-600">
		Ringkasan AI untuk <strong>{regionSlug}</strong> (mode: {mode}).
	</p>
</section>
