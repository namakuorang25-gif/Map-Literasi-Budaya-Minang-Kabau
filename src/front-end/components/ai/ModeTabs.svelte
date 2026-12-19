<script>
	let { active = $bindable('umum') } = $props();
	const modes = [
		{ id: '30-detik', label: '30 detik' },
		{ id: 'umum', label: 'Umum' },
		{ id: 'smp', label: 'Untuk SMP' }
	];
</script>

<div class="inline-flex rounded-lg border border-stone-200 bg-stone-100 p-1">
	{#each modes as mode (mode.id)}
		<button
			type="button"
			onclick={() => (active = mode.id)}
			class={active === mode.id
				? 'rounded-md bg-white px-2.5 py-1 text-xs font-medium text-stone-900 shadow-sm'
				: 'rounded-md px-2.5 py-1 text-xs text-stone-600'}
		>
			{mode.label}
		</button>
	{/each}
</div>
