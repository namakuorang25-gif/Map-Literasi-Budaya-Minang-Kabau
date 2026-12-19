<script>
	import '../app.css';
	import Navbar from '#lib/components/layout/Navbar.svelte';
	import SplashScreen from '#lib/components/layout/SplashScreen.svelte';

	let { children } = $props();
</script>

<SplashScreen />
<div class="min-h-screen bg-songket-pattern text-stone-800">
	<Navbar />
	<main class="mx-auto max-w-6xl px-4 py-8">
		{@render children()}
	</main>
</div>
