<script>
	import { resolve } from '$app/paths';

	let {
		title = '',
		subtitle = '',
		badge = '',
		stats = [],
		logoHref = '',
		logoSrc = ''
	} = $props();
</script>

<div
	class="relative mb-6 overflow-hidden rounded-2xl bg-gradient-to-r from-[#6B0F0F] via-[#9B2C16] to-[#C46218] p-6 text-white shadow-lg md:p-8"
>
	<!-- Motif Songket / Batik di Sudut Kiri Bawah -->
	<div
		class="pointer-events-none absolute -bottom-12 -left-12 h-48 w-48 rotate-45 opacity-25"
		style="background-image: url('data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 width=%2236%22 height=%2236%22 viewBox=%220 0 36 36%22%3E%3Cg fill=%22none%22 stroke=%22%23FDE68A%22 stroke-width=%221.2%22%3E%3Cpath d=%22M18 2L34 18L18 34L2 18Z%22/%3E%3Cpath d=%22M18 9L27 18L18 27L9 18Z%22/%3E%3Ccircle cx=%2218%22 cy=%2218%22 r=%222%22 fill=%22%23FDE68A%22/%3E%3C/g%3E%3C/svg%3E'); background-size: 36px 36px;"
	></div>

	<!-- Motif Songket / Batik di Sudut Kanan Atas -->
	<div
		class="pointer-events-none absolute -top-12 -right-12 h-56 w-56 rotate-45 opacity-30"
		style="background-image: url('data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 width=%2236%22 height=%2236%22 viewBox=%220 0 36 36%22%3E%3Cg fill=%22none%22 stroke=%22%23FDE68A%22 stroke-width=%221.2%22%3E%3Cpath d=%22M18 2L34 18L18 34L2 18Z%22/%3E%3Cpath d=%22M18 9L27 18L18 27L9 18Z%22/%3E%3Ccircle cx=%2218%22 cy=%2218%22 r=%222%22 fill=%22%23FDE68A%22/%3E%3C/g%3E%3C/svg%3E'); background-size: 36px 36px;"
	></div>

	<!-- Isi Banner -->
	<div class="relative z-10 flex flex-col gap-5 md:flex-row md:items-center md:justify-between">
		<div>
			<div class="flex items-center gap-3">
				{#if logoHref && logoSrc}
					<a
						href={resolve(logoHref)}
						aria-label="Kembali ke peta"
						class="shrink-0 rounded-lg focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white"
					>
						<img src={logoSrc} alt="" class="h-12 w-12 object-contain sm:h-14 sm:w-14" />
					</a>
				{/if}
				<h1 class="text-2xl font-bold tracking-tight text-white md:text-3xl">
					{title}
				</h1>
			</div>
			{#if subtitle}
				<p class="mt-1.5 max-w-xl text-sm text-amber-50/90">
					{subtitle}
				</p>
			{/if}

			{#if badge}
				<div class="mt-4">
					<span
						class="inline-flex items-center gap-1.5 rounded-full bg-[#FEF3C7] px-3.5 py-1 text-xs font-semibold text-[#78350F] shadow-sm"
					>
						<svg class="h-3.5 w-3.5 shrink-0" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
							<path d="M12 2L14.4 9.6L22 12L14.4 14.4L12 22L9.6 14.4L2 12L9.6 9.6L12 2Z" />
						</svg>
						{badge}
					</span>
				</div>
			{/if}
		</div>

		{#if stats.length > 0}
			<div class="flex gap-3 self-start md:self-center">
				{#each stats as stat (stat.label)}
					<div
						class="min-w-[100px] rounded-xl border border-white/25 bg-white/15 px-4 py-3 text-center backdrop-blur-sm"
					>
						<div class="text-2xl font-bold text-white">{stat.value}</div>
						<div class="mt-0.5 text-[11px] font-medium text-amber-50/90">{stat.label}</div>
					</div>
				{/each}
			</div>
		{/if}
	</div>
</div>