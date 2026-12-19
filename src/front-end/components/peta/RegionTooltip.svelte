<script>
	let { region = null } = $props();
</script>

{#if region}
	<div class="pointer-events-none rounded-lg bg-stone-900 px-3 py-1.5 text-xs text-white shadow">
		{region.name}
	</div>
{/if}
