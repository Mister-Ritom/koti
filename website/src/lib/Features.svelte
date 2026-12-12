<section id="features" class="features-section">
  <div class="container">
    <div class="section-header">
      <div class="badge">Engineered for Focus</div>
      <h2 class="section-title">Everything you need. <br /><span class="text-gradient">Nothing you don't.</span></h2>
      <p class="section-subtitle">
        We stripped away the clutter, the predatory analytics, and the fragile bank syncing APIs. 
        Koti brings you pure, unadulterated clarity over your money.
      </p>
    </div>

    <div class="grid-3">
      <!-- Feature 1 -->
      <div class="feature-card glass glass-glow">
        <div class="feature-icon-wrap cyan">
          <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
            <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
          </svg>
        </div>
        <h3 class="feature-heading">100% Offline & Private</h3>
        <p class="feature-text">
          Zero remote servers. No tracking scripts or ads. Your transactions remain in an encrypted SQLite database stored exclusively on your device.
        </p>
      </div>

      <!-- Feature 2 -->
      <div class="feature-card glass glass-glow">
        <div class="feature-icon-wrap emerald">
          <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"/>
          </svg>
        </div>
        <h3 class="feature-heading">Lightning-Fast Entry</h3>
        <p class="feature-text">
          Log an expense in under three seconds. Our intelligent brand matcher automatically picks logos and categories for hundreds of popular brands.
        </p>
      </div>

      <!-- Feature 3 -->
      <div class="feature-card glass glass-glow">
        <div class="feature-icon-wrap indigo">
          <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <line x1="18" y1="20" x2="18" y2="10"/>
            <line x1="12" y1="20" x2="12" y2="4"/>
            <line x1="6" y1="20" x2="6" y2="14"/>
          </svg>
        </div>
        <h3 class="feature-heading">Beautiful Analytics</h3>
        <p class="feature-text">
          Gain deep visibility into your spending trends, monthly burn rate, and category breakdowns with smooth, interactive charts.
        </p>
      </div>

      <!-- Feature 4 -->
      <div class="feature-card glass glass-glow">
        <div class="feature-icon-wrap orange">
          <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
          </svg>
        </div>
        <h3 class="feature-heading">Biometric Security</h3>
        <p class="feature-text">
          Protect sensitive financial logs with Apple Face ID / Touch ID or Android Biometrics, governed strictly by your phone's native hardware enclave.
        </p>
      </div>

      <!-- Feature 5 -->
      <div class="feature-card glass glass-glow">
        <div class="feature-icon-wrap cyan">
          <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <circle cx="12" cy="12" r="10"/>
            <line x1="2" y1="12" x2="22" y2="12"/>
            <path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/>
          </svg>
        </div>
        <h3 class="feature-heading">150+ World Currencies</h3>
        <p class="feature-text">
          Whether you calculate in USD, EUR, GBP, INR, JPY, or CAD, seamlessly switch currencies and regional formats with one tap.
        </p>
      </div>

      <!-- Feature 6 -->
      <div class="feature-card glass glass-glow">
        <div class="feature-icon-wrap emerald">
          <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/>
            <polyline points="7 10 12 15 17 10"/>
            <line x1="12" y1="15" x2="12" y2="3"/>
          </svg>
        </div>
        <h3 class="feature-heading">Complete Data Ownership</h3>
        <p class="feature-text">
          Your data is yours forever. Export your entire history to human-readable JSON files or restore backups whenever you switch devices.
        </p>
      </div>
    </div>
  </div>
</section>

<style>
  .features-section {
    padding: 100px 0;
    position: relative;
  }

  .section-header {
    text-align: center;
    max-width: 680px;
    margin: 0 auto 60px;
  }

  .section-title {
    font-size: clamp(2rem, 4vw, 3rem);
    font-weight: 800;
    letter-spacing: -0.02em;
    margin: 16px 0 20px;
    line-height: 1.2;
  }

  .section-subtitle {
    font-size: 1.1rem;
    color: var(--text-secondary);
    line-height: 1.6;
  }

  .feature-card {
    padding: 32px;
    border-radius: var(--radius-lg);
    display: flex;
    flex-direction: column;
    align-items: flex-start;
    transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
  }

  .feature-card:hover {
    transform: translateY(-4px);
  }

  .feature-icon-wrap {
    width: 52px;
    height: 52px;
    border-radius: 14px;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-bottom: 24px;
  }

  .feature-icon-wrap.cyan {
    background: rgba(56, 189, 248, 0.12);
    color: var(--accent-cyan);
    border: 1px solid rgba(56, 189, 248, 0.25);
  }

  .feature-icon-wrap.emerald {
    background: rgba(52, 211, 153, 0.12);
    color: var(--accent-emerald);
    border: 1px solid rgba(52, 211, 153, 0.25);
  }

  .feature-icon-wrap.indigo {
    background: rgba(129, 140, 248, 0.12);
    color: var(--accent-indigo);
    border: 1px solid rgba(129, 140, 248, 0.25);
  }

  .feature-icon-wrap.orange {
    background: rgba(251, 146, 60, 0.12);
    color: var(--accent-orange);
    border: 1px solid rgba(251, 146, 60, 0.25);
  }

  .feature-heading {
    font-size: 1.25rem;
    font-weight: 700;
    margin-bottom: 12px;
    color: var(--text-primary);
  }

  .feature-text {
    font-size: 0.95rem;
    color: var(--text-secondary);
    line-height: 1.6;
  }
</style>
