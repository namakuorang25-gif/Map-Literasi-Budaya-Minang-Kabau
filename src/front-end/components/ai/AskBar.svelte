<script>
	let { regionSlug = null } = $props();
	let question = $state('');
</script>

<form class="flex gap-2" onsubmit={(e) => e.preventDefault()}>
	<input
		type="text"
		bind:value={question}
		placeholder={`Tanya seputar ${regionSlug ?? 'budaya Minang'}...`}
		class="flex-1 rounded-lg border border-stone-300 px-3 py-2 text-sm"
	/>
	<button type="submit" class="rounded-lg bg-amber-700 px-4 py-2 text-sm font-medium text-white">
		Tanya
	</button>
</form>
