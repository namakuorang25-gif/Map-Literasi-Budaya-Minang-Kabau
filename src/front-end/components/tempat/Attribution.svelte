<script>
	let { text = '' } = $props();
</script>

{#if text}
	<p class="text-xs text-stone-500">Sumber &amp; atribusi: {text}</p>
{/if}
