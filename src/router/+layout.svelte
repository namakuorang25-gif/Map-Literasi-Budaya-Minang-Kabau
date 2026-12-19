<script>
	import '../app.css';
	import Navbar from '#lib/components/layout/Navbar.svelte';
	import SplashScreen from '#lib/components/layout/SplashScreen.svelte';

	let { children } = $props();
</script>

<SplashScreen />
<Navbar />
<main class="mx-auto max-w-6xl px-4 py-6">
	{@render children()}
</main>
