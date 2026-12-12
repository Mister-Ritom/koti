<script>
  import { onMount } from 'svelte';
  import Navbar from './lib/Navbar.svelte';
  import Hero from './lib/Hero.svelte';
  import Features from './lib/Features.svelte';
  import Download from './lib/Download.svelte';
  import PrivacyPolicy from './lib/PrivacyPolicy.svelte';
  import TermsOfService from './lib/TermsOfService.svelte';
  import Footer from './lib/Footer.svelte';

  let currentRoute = $state('home');

  function updateRouteFromLocation() {
    const hash = window.location.hash.toLowerCase();
    const path = window.location.pathname.toLowerCase();

    if (hash === '#privacy' || path === '/privacy') {
      currentRoute = 'privacy';
    } else if (hash === '#terms' || path === '/terms') {
      currentRoute = 'terms';
    } else {
      currentRoute = 'home';
    }
  }

  function navigate(route) {
    currentRoute = route;
    if (route === 'home') {
      window.location.hash = '';
      history.pushState(null, '', '/');
    } else {
      window.location.hash = `#${route}`;
      history.pushState(null, '', `/${route}`);
    }
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }

  onMount(() => {
    updateRouteFromLocation();
    window.addEventListener('hashchange', updateRouteFromLocation);
    window.addEventListener('popstate', updateRouteFromLocation);

    return () => {
      window.removeEventListener('hashchange', updateRouteFromLocation);
      window.removeEventListener('popstate', updateRouteFromLocation);
    };
  });
</script>

<div class="app-layout">
  <Navbar {currentRoute} {navigate} />

  <main class="main-content">
    {#if currentRoute === 'home'}
      <Hero />
      <Features />
      <Download />
    {:else if currentRoute === 'privacy'}
      <PrivacyPolicy onBack={() => navigate('home')} />
    {:else if currentRoute === 'terms'}
      <TermsOfService onBack={() => navigate('home')} />
    {/if}
  </main>

  <Footer {navigate} />
</div>

<style>
  .app-layout {
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    background-color: var(--bg-primary);
  }

  .main-content {
    flex: 1;
  }
</style>
