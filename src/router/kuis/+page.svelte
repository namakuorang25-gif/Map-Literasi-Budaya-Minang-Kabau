<script>
	import PassportGrid from '#lib/components/kuis/PassportGrid.svelte';
	import QuizCard from '#lib/components/kuis/QuizCard.svelte';
	import PageBanner from '#lib/components/layout/PageBanner.svelte';

	let { data } = $props();
</script>

<div class="space-y-6">
	<PageBanner
		title="Paspor Budaya & Kuis"
		subtitle="Uji pengetahuanmu tentang adat, kuliner, dan sejarah di tiap daerah untuk mengumpulkan stempel paspor."
		stats={[
			{ value: String(data.regions.length), label: 'Target Stempel' }
		]}
	/>
	<PassportGrid regions={data.regions} stamps={data.passport.stamps} />
	<QuizCard />
</div>