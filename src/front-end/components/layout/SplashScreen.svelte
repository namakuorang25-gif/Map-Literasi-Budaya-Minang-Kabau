<script>
	import { onMount } from 'svelte';
	import { uiState } from '#lib/state/ui.svelte.js';

	let fact = $state('');

	onMount(async () => {
		try {
			const res = await fetch('/api/fakta');
			if (res.ok) {
				const data = await res.json();
				fact = data.fact ?? '';
			}
		} catch {
			// Abaikan jika gagal mengambil fakta splash
		} finally {
			uiState.splashVisible = false;
		}
	});
</script>

{#if uiState.splashVisible && fact}
	<div class="fixed inset-0 z-50 flex items-center justify-center bg-amber-950/80 p-6 text-white">
		<div class="max-w-md rounded-2xl bg-amber-900 p-6 text-center shadow-xl">
			<p class="text-xs uppercase tracking-widest text-amber-200">Tahukah kamu?</p>
			<p class="mt-3 text-base">{fact}</p>
		</div>
	</div>
{/if}
