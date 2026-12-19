<script>
	let { stop = { title: '', region: '', note: '' }, index = 0 } = $props();
</script>

<article class="rounded-lg border border-stone-200 bg-white p-4">
	<p class="text-xs font-semibold text-amber-700">Pemberhentian {index + 1}</p>
	<h3 class="font-semibold text-stone-900">{stop.title}</h3>
	<p class="text-sm text-stone-600">{stop.note}</p>
</article>
