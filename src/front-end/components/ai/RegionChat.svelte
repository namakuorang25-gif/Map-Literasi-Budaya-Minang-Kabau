<script>
	import ChatBubble from './ChatBubble.svelte';
	import SourceList from './SourceList.svelte';
	import { readSseStream } from '../../services/sse.js';

	let { region } = $props();
	let question = $state('');
	let messages = $state([]);
	let isStreaming = $state(false);
	let errorMessage = $state('');
	let nextMessageId = 0;

	async function submitQuestion(event) {
		event.preventDefault();
		const prompt = question.trim();
		if (!prompt || isStreaming) return;

		question = '';
		errorMessage = '';
		messages.push({
			id: nextMessageId++,
			role: 'user',
			text: prompt,
			sources: []
		});
		const answerId = nextMessageId++;
		messages.push({ id: answerId, role: 'assistant', text: '', sources: [] });
		isStreaming = true;

		let streamError = null;
		try {
			await readSseStream(
				'/api/ai/tanya',
				{ question: prompt, regionSlug: region.slug },
				(eventName, data) => {
					const answerIndex = messages.findIndex((message) => message.id === answerId);
					if (answerIndex < 0) return;

					if (eventName === 'token' && typeof data === 'string') {
						messages[answerIndex].text += data;
					} else if (eventName === 'sources' && Array.isArray(data)) {
						messages[answerIndex].sources = data;
					} else if (eventName === 'error') {
						streamError = data.message ?? 'Jawaban AI gagal dimuat.';
					}
				}
			);
			if (streamError) throw new Error(streamError);
			if (!messages.find((message) => message.id === answerId)?.text) {
				throw new Error('AI tidak mengembalikan jawaban. Silakan coba lagi.');
			}
		} catch (error) {
			if (!messages.find((message) => message.id === answerId)?.text) {
				messages = messages.filter((message) => message.id !== answerId);
			}
			errorMessage =
				error instanceof Error ? error.message : 'Pertanyaan tidak dapat dikirim.';
		} finally {
			isStreaming = false;
		}
	}
</script>

<section
	class="overflow-hidden rounded-2xl border border-stone-200 bg-white shadow-sm"
	aria-busy={isStreaming}
>
	<div class="border-b border-stone-100 px-5 py-4">
		<h2 class="text-lg font-bold text-[#3d0c08]">Tanya AI tentang {region.name}</h2>
		<p class="mt-1 text-sm text-stone-600">
			Tanyakan budaya, sejarah, atau tempat menarik. Jawaban menyertakan sumber jika tersedia.
		</p>
	</div>

	<div class="max-h-96 space-y-3 overflow-y-auto p-5" aria-live="polite">
		{#if messages.length === 0}
			<p class="text-sm text-stone-500">
				Belum ada pertanyaan. Mulai percakapan tentang {region.name}.
			</p>
		{/if}
		{#each messages as message (message.id)}
			<div class="space-y-2">
				<ChatBubble role={message.role} text={message.text || 'AI sedang mencari jawaban...'} />
				{#if message.role === 'assistant'}
					<SourceList sources={message.sources} />
				{/if}
			</div>
		{/each}
		{#if errorMessage}
			<p role="alert" class="rounded-lg bg-rose-50 px-3 py-2 text-sm text-rose-800">
				{errorMessage}
			</p>
		{/if}
	</div>

	<form
		class="flex flex-col gap-3 border-t border-stone-100 p-4 sm:flex-row"
		onsubmit={submitQuestion}
	>
		<label class="sr-only" for="region-ai-question">Pertanyaan untuk AI</label>
		<input
			id="region-ai-question"
			bind:value={question}
			disabled={isStreaming}
			placeholder={`Tanyakan sesuatu tentang ${region.name}...`}
			class="min-w-0 flex-1 rounded-lg border border-stone-300 px-3 py-2.5 text-sm text-stone-900 outline-none placeholder:text-stone-400 focus-visible:border-amber-800 focus-visible:ring-2 focus-visible:ring-amber-800/30 disabled:bg-stone-100"
		/>
		<button
			type="submit"
			disabled={isStreaming || !question.trim()}
			class="min-h-10 shrink-0 rounded-lg bg-[#67140f] px-5 py-2.5 text-sm font-semibold text-white transition-colors hover:bg-[#4d0f0b] active:bg-[#360703] disabled:cursor-not-allowed disabled:opacity-50 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-amber-800"
		>
			{isStreaming ? 'Menjawab...' : 'Kirim'}
		</button>
	</form>
</section>
