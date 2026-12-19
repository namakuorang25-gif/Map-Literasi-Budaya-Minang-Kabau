<script>
  let {
    label = "",
    logo = null,
    progress = 0,
    earned = false,
    selected = false,
    onSelect = () => {},
  } = $props();

  let imageOpacity = $derived(Math.min(1, Math.max(0, progress / 100)));
</script>

<button
  type="button"
  aria-pressed={selected}
  aria-label={`${label}, progres logo ${Math.round(progress)} persen${earned ? ", stempel didapat" : ""}`}
  onclick={onSelect}
  class={selected
    ? "flex min-h-[4.5rem] w-full items-center gap-3 rounded-full border border-amber-700 bg-amber-50 px-3 py-2 text-left text-sm font-semibold text-amber-950 shadow-sm transition hover:bg-amber-100 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-amber-700"
    : earned
      ? "flex min-h-[4.5rem] w-full items-center gap-3 rounded-full border border-amber-600 bg-amber-50 px-3 py-2 text-left text-sm font-medium text-amber-900 transition hover:bg-amber-100 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-amber-700"
      : "flex min-h-[4.5rem] w-full items-center gap-3 rounded-full border border-dashed border-stone-300 bg-white px-3 py-2 text-left text-sm text-stone-600 transition hover:border-amber-500 hover:bg-amber-50 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-amber-700"}
>
  <span
    class="flex h-12 w-12 shrink-0 items-center justify-center overflow-hidden rounded-full border border-stone-200 bg-white"
  >
    {#if logo}
      <img
        src={logo}
        alt=""
        class="h-full w-full rounded-full object-contain p-1 transition-opacity duration-300"
        style:opacity={imageOpacity}
      />
    {/if}
  </span>
  <span class="min-w-0 flex-1 leading-tight">{label}</span>
  <span class="shrink-0 text-xs tabular-nums text-stone-500">
    {Math.round(progress)}%
  </span>
</button>
