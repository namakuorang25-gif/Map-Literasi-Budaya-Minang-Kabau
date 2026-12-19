<script>
	let { role = 'assistant', text = '' } = $props();
</script>

<div
	class={role === 'user'
		? 'ml-auto max-w-md rounded-xl bg-amber-700 px-3 py-2 text-sm text-white'
		: 'mr-auto max-w-md rounded-xl bg-stone-100 px-3 py-2 text-sm text-stone-800'}
>
	{text}
</div>
