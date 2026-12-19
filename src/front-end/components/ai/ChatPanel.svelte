<script>
	import ChatBubble from './ChatBubble.svelte';
	import SourceList from './SourceList.svelte';

	let { messages = [], sources = [] } = $props();
</script>

<div class="space-y-3 rounded-xl border border-stone-200 bg-white p-4">
	{#each messages as msg, i (i)}
		<ChatBubble role={msg.role} text={msg.text} />
	{/each}
	<SourceList {sources} />
</div>
