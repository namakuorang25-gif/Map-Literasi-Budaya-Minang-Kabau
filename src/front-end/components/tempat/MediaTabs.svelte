<script>
	import ModelViewer from './ModelViewer.svelte';

	let { place } = $props();
	let tab = $state('3d');
</script>

<div class="space-y-3">
	<div class="flex gap-2">
		{#each ['3d', 'foto', 'ar'] as item (item)}
			<button
				type="button"
				onclick={() => (tab = item)}
				class={tab === item
					? 'rounded-lg bg-amber-700 px-3 py-1 text-sm uppercase text-white'
					: 'rounded-lg border border-stone-300 px-3 py-1 text-sm uppercase text-stone-700'}
			>
				{item}
			</button>
		{/each}
	</div>
	{#if tab === '3d'}
		<ModelViewer modelUrl={place.modelUrl} alt={place.name} />
	{:else if tab === 'foto'}
		<div class="rounded-xl border border-stone-200 bg-white p-6 text-sm text-stone-600">
			Foto: {place.photoUrl}
		</div>
	{:else}
		<div class="rounded-xl border border-stone-200 bg-white p-6 text-sm text-stone-600">
			Mode AR untuk {place.name}
		</div>
	{/if}
</div>
