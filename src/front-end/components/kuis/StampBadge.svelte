<script>
	let { label = '', earned = false } = $props();
</script>

<div
	class={earned
		? 'rounded-xl border border-amber-600 bg-amber-50 p-3 text-center text-sm font-medium text-amber-900'
		: 'rounded-xl border border-dashed border-stone-300 bg-white p-3 text-center text-sm text-stone-400'}
>
	{label}
</div>
