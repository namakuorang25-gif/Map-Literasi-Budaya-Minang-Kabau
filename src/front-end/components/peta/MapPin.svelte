<script>
	let { label = '', iconUrl = '' } = $props();
</script>

<span class="inline-flex items-center gap-1 rounded-full bg-white px-2 py-1 text-xs shadow">
	{#if iconUrl}
		<img src={iconUrl} alt={label} class="h-4 w-4 object-contain" />
	{/if}
	{label}
</span>
