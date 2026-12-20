<script>
  import PassportGrid from "#lib/components/kuis/PassportGrid.svelte";
  import QuizCard from "#lib/components/kuis/QuizCard.svelte";
  import PageBanner from "#lib/components/layout/PageBanner.svelte";

  let { data } = $props();
  let quizRegions = $derived(
    data.regions.filter((region) => region.quizAvailable),
  );
  let selectedRegion = $state(null);
  let progressBySlug = $state({});
  let awardedStamps = $state([]);
  let stamps = $derived.by(() => {
    const merged = data.passport.stamps.map((stamp) => ({ ...stamp }));
    for (const stamp of awardedStamps) {
      const index = merged.findIndex(
        (item) => item.regionSlug === stamp.regionSlug,
      );
      if (index < 0) {
        merged.push(stamp);
      } else {
        const existing = merged[index];
        merged[index] = {
          ...existing,
          ...stamp,
          score: Math.max(existing.score ?? 0, stamp.score ?? 0),
        };
      }
    }
    return merged;
  });

  function handleQuizProgress({ regionSlug, progress, stamp }) {
    progressBySlug = {
      ...progressBySlug,
      [regionSlug]: Math.max(progressBySlug[regionSlug] ?? 0, progress),
    };

    if (!stamp?.awarded || !stamp.stamp) return;
    const updatedStamp = stamp.stamp;
    const existingIndex = awardedStamps.findIndex(
      (item) => item.regionSlug === regionSlug,
    );
    if (existingIndex < 0) {
      awardedStamps = [...awardedStamps, updatedStamp];
      return;
    }

    awardedStamps = awardedStamps.map((item, index) =>
      index === existingIndex
        ? {
            ...item,
            ...updatedStamp,
            score: Math.max(item.score, updatedStamp.score),
          }
        : item,
    );
  }
</script>

<div class="space-y-6">
  <PageBanner
    title="Paspor Budaya & Kuis"
    subtitle="Uji pengetahuanmu tentang adat, kuliner, dan sejarah di kota yang telah memiliki soal kuis."
    stats={[{ value: String(quizRegions.length), label: "Kota dengan Kuis" }]}
    logoHref="/peta"
    logoSrc="/logo/ikon-peta-minangkabau-transparent.png"
  />
  <PassportGrid
    regions={quizRegions}
    {stamps}
    selectedSlug={selectedRegion?.slug ?? null}
    {progressBySlug}
    onSelect={(region) => (selectedRegion = region)}
  />
  {#key selectedRegion?.slug ?? ""}
    <QuizCard region={selectedRegion} onProgress={handleQuizProgress} />
  {/key}
  <div class="flex justify-center">
    <img
      src="/foto/kuis-mascot.png"
      alt=""
      aria-hidden="true"
      class="pointer-events-none h-auto w-[clamp(8rem,22vw,14rem)] max-h-[28vh] select-none object-contain"
    />
  </div>
</div>
