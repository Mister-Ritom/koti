<script>
  let { currentRoute = 'home', navigate = () => {} } = $props();
  let mobileMenuOpen = $state(false);

  function handleNav(route, event) {
    if (event) event.preventDefault();
    navigate(route);
    mobileMenuOpen = false;
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }
</script>

<nav class="navbar glass">
  <div class="container nav-content">
    <a href="/" class="brand" onclick={(e) => handleNav('home', e)}>
      <img src="/logo.png" alt="Koti Logo" class="brand-logo" />
      <span class="brand-name">Koti</span>
    </a>

    <div class="nav-links desktop-only">
      <a href="#features" class:active={currentRoute === 'home'} onclick={(e) => handleNav('home', e)}>Features</a>
      <a href="#privacy" class:active={currentRoute === 'privacy'} onclick={(e) => handleNav('privacy', e)}>Privacy Policy</a>
      <a href="#terms" class:active={currentRoute === 'terms'} onclick={(e) => handleNav('terms', e)}>Terms of Service</a>
      <a href="mailto:me@ritom.in" class="support-link">Contact Support</a>
    </div>

    <div class="nav-actions desktop-only">
      <a href="#download" class="btn btn-primary" onclick={(e) => handleNav('home', e)}>
        <span>Download Koti</span>
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
          <path d="M12 5v14M19 12l-7 7-7-7"/>
        </svg>
      </a>
    </div>

    <!-- Mobile Hamburger Toggle -->
    <button class="mobile-toggle mobile-only" onclick={() => mobileMenuOpen = !mobileMenuOpen} aria-label="Toggle menu">
      <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        {#if mobileMenuOpen}
          <path d="M18 6L6 18M6 6l12 12" stroke-linecap="round"/>
        {:else}
          <path d="M4 6h16M4 12h16M4 18h16" stroke-linecap="round"/>
        {/if}
      </svg>
    </button>
  </div>

  {#if mobileMenuOpen}
    <div class="mobile-drawer glass mobile-only">
      <a href="#features" onclick={(e) => handleNav('home', e)}>Features</a>
      <a href="#privacy" onclick={(e) => handleNav('privacy', e)}>Privacy Policy</a>
      <a href="#terms" onclick={(e) => handleNav('terms', e)}>Terms of Service</a>
      <a href="mailto:me@ritom.in">Contact Support</a>
      <a href="#download" class="btn btn-primary btn-block" onclick={(e) => handleNav('home', e)}>Download Koti</a>
    </div>
  {/if}
</nav>

<style>
  .navbar {
    position: sticky;
    top: 0;
    left: 0;
    right: 0;
    z-index: 100;
    border-bottom: 1px solid var(--border);
    transition: all 0.3s ease;
  }

  .nav-content {
    display: flex;
    align-items: center;
    justify-content: space-between;
    height: 72px;
  }

  .brand {
    display: flex;
    align-items: center;
    gap: 12px;
  }

  .brand-logo {
    width: 38px;
    height: 38px;
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.4);
  }

  .brand-name {
    font-size: 1.4rem;
    font-weight: 800;
    letter-spacing: -0.02em;
    color: var(--text-primary);
  }

  .nav-links {
    display: flex;
    align-items: center;
    gap: 28px;
  }

  .nav-links a {
    font-size: 0.95rem;
    font-weight: 500;
    color: var(--text-secondary);
    transition: color 0.2s;
  }

  .nav-links a:hover, .nav-links a.active {
    color: var(--text-primary);
  }

  .support-link {
    color: var(--accent-cyan) !important;
  }

  .btn {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 10px 20px;
    border-radius: 12px;
    font-weight: 600;
    font-size: 0.92rem;
    transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
  }

  .btn-primary {
    background: linear-gradient(135deg, #38bdf8 0%, #0284c7 100%);
    color: #ffffff;
    box-shadow: 0 4px 14px rgba(56, 189, 248, 0.3);
  }

  .btn-primary:hover {
    transform: translateY(-1px);
    box-shadow: 0 6px 20px rgba(56, 189, 248, 0.45);
  }

  .mobile-toggle {
    color: var(--text-primary);
    padding: 8px;
  }

  .mobile-drawer {
    display: flex;
    flex-direction: column;
    gap: 18px;
    padding: 24px;
    border-top: 1px solid var(--border);
  }

  .mobile-drawer a {
    font-size: 1.05rem;
    font-weight: 600;
    color: var(--text-secondary);
  }

  .btn-block {
    justify-content: center;
    margin-top: 8px;
  }

  .desktop-only { display: flex; }
  .mobile-only { display: none; }

  @media (max-width: 768px) {
    .desktop-only { display: none; }
    .mobile-only { display: block; }
  }
</style>
