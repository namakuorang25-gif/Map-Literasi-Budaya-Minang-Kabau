<script>
	let days = $state(2);
</script>

<form class="flex flex-wrap items-end gap-3 rounded-xl border border-stone-200 bg-white p-4" onsubmit={(e) => e.preventDefault()}>
	<label class="text-sm">
		<span class="block text-stone-600">Durasi (hari)</span>
		<input type="number" min="1" max="7" bind:value={days} class="mt-1 w-24 rounded-lg border border-stone-300 px-2 py-1" />
	</label>
	<button type="submit" class="rounded-lg bg-amber-700 px-4 py-2 text-sm font-medium text-white">
		Susun Rute AI
	</button>
</form>
