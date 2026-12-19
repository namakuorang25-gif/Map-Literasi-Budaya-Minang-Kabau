<script>
	import PassportGrid from '#lib/components/kuis/PassportGrid.svelte';
	import QuizCard from '#lib/components/kuis/QuizCard.svelte';

	let { data } = $props();
</script>

<div class="space-y-6">
	<h1 class="text-2xl font-bold">Paspor Budaya &amp; Kuis</h1>
	<PassportGrid regions={data.regions} stamps={data.passport.stamps} />
	<QuizCard />
</div>
