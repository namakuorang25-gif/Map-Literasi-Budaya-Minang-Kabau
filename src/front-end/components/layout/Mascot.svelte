<script>
	let { mood = 'default' } = $props();
</script>

<div class="inline-flex items-center gap-2 rounded-full bg-amber-100 px-3 py-1 text-sm text-amber-900" data-mood={mood}>
	<span>Maskot Literasi Minang</span>
</div>
