<script>
	let { sources = [] } = $props();
</script>

{#if sources.length > 0}
	<div class="border-t border-stone-200 pt-2 text-xs text-stone-600">
		<p class="font-semibold">Sumber:</p>
		<ul class="mt-1 list-disc pl-4">
			{#each sources as src (src.id)}
				<li>
					{#if src.sourceUrl}
						<a href={src.sourceUrl} target="_blank" rel="noreferrer" class="text-amber-700 underline">
							{src.title}
						</a>
					{:else}
						{src.title}
					{/if}
				</li>
			{/each}
		</ul>
	</div>
{/if}
