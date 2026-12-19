<script>
	let { question = null } = $props();
</script>

<div class="rounded-xl border border-stone-200 bg-white p-6">
	{#if question}
		<p class="font-medium text-stone-900">{question.prompt}</p>
	{:else}
		<p class="text-sm text-stone-600">Pilih daerah di paspor untuk mulai mengerjakan kuis.</p>
	{/if}
</div>
