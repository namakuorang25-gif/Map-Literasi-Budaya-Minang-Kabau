<script>
	let { modelUrl = '', alt = '' } = $props();
</script>

<div class="rounded-xl border border-dashed border-stone-300 bg-stone-100 p-8 text-center text-sm text-stone-600">
	Placeholder 3D <code>&lt;model-viewer&gt;</code> untuk {alt || modelUrl}
</div>
