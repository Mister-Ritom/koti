<script>
  let { navigate = () => {} } = $props();

  function handleNav(route, event) {
    if (event) event.preventDefault();
    navigate(route);
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }
</script>

<footer class="footer glass">
  <div class="container footer-content">
    <div class="footer-top">
      <div class="footer-brand">
        <a href="/" class="brand-line" onclick={(e) => handleNav('home', e)}>
          <img src="/logo.png" alt="Koti Logo" class="brand-logo" />
          <span class="brand-name">Koti</span>
        </a>
        <p class="brand-tagline">
          The offline-first personal spending & balance tracker. Built for clarity, speed, and uncompromising privacy.
        </p>
      </div>

      <div class="footer-columns">
        <div class="footer-col">
          <div class="col-title">App</div>
          <a href="#features" onclick={(e) => handleNav('home', e)}>Features</a>
          <a href="#download" onclick={(e) => handleNav('home', e)}>Download</a>
          <a href="#download" onclick={(e) => handleNav('home', e)}>iOS & Android</a>
        </div>

        <div class="footer-col">
          <div class="col-title">Legal & Security</div>
          <a href="#privacy" onclick={(e) => handleNav('privacy', e)}>Privacy Policy</a>
          <a href="#terms" onclick={(e) => handleNav('terms', e)}>Terms of Service</a>
          <span class="offline-tag">100% Offline-First</span>
        </div>

        <div class="footer-col">
          <div class="col-title">Support & Contact</div>
          <a href="mailto:me@ritom.in">me@ritom.in</a>
          <a href="https://koti.app">https://koti.app</a>
        </div>
      </div>
    </div>

    <div class="footer-bottom">
      <div>© {new Date().getFullYear()} Koti. Crafted with care by Ritom. All rights reserved.</div>
      <div class="footer-note">No cookies. No tracking. Pure software.</div>
    </div>
  </div>
</footer>

<style>
  .footer {
    border-top: 1px solid var(--border);
    padding: 64px 0 32px;
    margin-top: 60px;
    background: #070709;
  }

  .footer-top {
    display: flex;
    justify-content: space-between;
    gap: 48px;
    padding-bottom: 48px;
    border-bottom: 1px solid var(--border);
  }

  @media (max-width: 860px) {
    .footer-top {
      flex-direction: column;
      gap: 36px;
    }
  }

  .footer-brand {
    max-width: 380px;
  }

  .brand-line {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 16px;
  }

  .brand-logo {
    width: 34px;
    height: 34px;
    border-radius: 8px;
  }

  .brand-name {
    font-size: 1.35rem;
    font-weight: 800;
    color: var(--text-primary);
  }

  .brand-tagline {
    font-size: 0.92rem;
    color: var(--text-secondary);
    line-height: 1.6;
  }

  .footer-columns {
    display: flex;
    gap: 56px;
    flex-wrap: wrap;
  }

  @media (max-width: 600px) {
    .footer-columns {
      gap: 32px;
    }
  }

  .footer-col {
    display: flex;
    flex-direction: column;
    gap: 12px;
  }

  .col-title {
    font-size: 0.82rem;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    font-weight: 700;
    color: var(--text-muted);
    margin-bottom: 4px;
  }

  .footer-col a {
    font-size: 0.92rem;
    color: var(--text-secondary);
    transition: color 0.2s;
  }

  .footer-col a:hover {
    color: var(--accent-cyan);
  }

  .offline-tag {
    font-size: 0.78rem;
    color: var(--accent-emerald);
    background: rgba(52, 211, 153, 0.1);
    padding: 3px 8px;
    border-radius: 6px;
    display: inline-block;
    width: fit-content;
  }

  .footer-bottom {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding-top: 28px;
    font-size: 0.85rem;
    color: var(--text-muted);
    flex-wrap: wrap;
    gap: 12px;
  }
</style>
