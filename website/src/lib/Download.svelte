<section id="download" class="download-section">
  <div class="container">
    <div class="download-box glass glass-glow">
      <div class="download-badge">
        <span class="badge-dot"></span>
        <span>Get Started Today</span>
      </div>

      <h2 class="download-title">Take control of your wealth beautifully.</h2>
      <p class="download-desc">
        Download Koti on your smartphone and start tracking your spending balance within seconds. Free forever, no registration.
      </p>

      <div class="platforms-grid">
        <!-- iOS Platform Card -->
        <div class="platform-card glass">
          <div class="platform-header">
            <svg class="platform-icon" viewBox="0 0 24 24" fill="currentColor">
              <path d="M18.71 19.5c-.83 1.24-1.71 2.45-3.05 2.47-1.34.03-1.77-.79-3.29-.79-1.53 0-2 .77-3.27.82-1.31.05-2.3-1.32-3.14-2.53C4.25 17 2.94 12.45 4.7 9.39c.87-1.52 2.43-2.48 4.12-2.51 1.28-.02 2.5.87 3.29.87.78 0 2.26-1.07 3.81-.91.65.03 2.47.26 3.64 1.98-.09.06-2.17 1.28-2.15 3.81.03 3.02 2.65 4.03 2.68 4.04-.03.07-.42 1.44-1.38 2.83M15.97 6.37c.64-.78 1.08-1.86.96-2.95-1 .04-2.14.65-2.82 1.44-.59.68-1.12 1.77-.98 2.83 1.12.09 2.2-.54 2.84-1.32z"/>
            </svg>
            <div>
              <div class="platform-name">Apple iOS</div>
              <div class="platform-compat">Requires iOS 15.0 or later</div>
            </div>
          </div>
          <p class="platform-notes">Optimized for iPhone with Face ID authentication and fluid animations.</p>
          <a href="#download" class="btn-download apple-btn">
            <span>Download on App Store</span>
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M7 17l9.2-9.2M17 17V7H7"/></svg>
          </a>
        </div>

        <!-- Android Platform Card -->
        <div class="platform-card glass">
          <div class="platform-header">
            <svg class="platform-icon" viewBox="0 0 24 24" fill="currentColor">
              <path d="M3.609 1.814L13.792 12 3.61 22.186a2.235 2.235 0 0 1-.22-.963V2.777c0-.356.08-.687.22-.963zM15.207 13.414l2.585 2.586-13.018 7.516 10.433-10.102zM17.792 10.586l3.355 1.937c1.137.657 1.137 1.725 0 2.382l-3.355 1.937-2.378-2.378 2.378-2.378zM4.774.484l13.018 7.516-2.585 2.586L4.774.484z"/>
            </svg>
            <div>
              <div class="platform-name">Google Android</div>
              <div class="platform-compat">Requires Android 8.0 or later</div>
            </div>
          </div>
          <p class="platform-notes">Includes dynamic color themes, biometric fingerprint lock, and instant entry.</p>
          <a href="#download" class="btn-download google-btn">
            <span>Get on Google Play</span>
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M7 17l9.2-9.2M17 17V7H7"/></svg>
          </a>
        </div>
      </div>

      <div class="support-footer-note">
        Need assistance, want to report a bug, or request a feature? 
        Email developer directly at <a href="mailto:me@ritom.in">me@ritom.in</a>
      </div>
    </div>
  </div>
</section>

<style>
  .download-section {
    padding: 60px 0 100px;
  }

  .download-box {
    border-radius: var(--radius-xl);
    padding: clamp(36px, 6vw, 64px);
    text-align: center;
    position: relative;
    overflow: hidden;
  }

  .download-badge {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 6px 14px;
    border-radius: 9999px;
    background: rgba(52, 211, 153, 0.1);
    border: 1px solid rgba(52, 211, 153, 0.25);
    color: var(--accent-emerald);
    font-size: 0.85rem;
    font-weight: 600;
    margin-bottom: 20px;
  }

  .download-title {
    font-size: clamp(2rem, 4vw, 3rem);
    font-weight: 800;
    margin-bottom: 16px;
    letter-spacing: -0.02em;
  }

  .download-desc {
    font-size: 1.15rem;
    color: var(--text-secondary);
    max-width: 600px;
    margin: 0 auto 48px;
    line-height: 1.6;
  }

  .platforms-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 24px;
    max-width: 820px;
    margin: 0 auto 36px;
  }

  @media (max-width: 768px) {
    .platforms-grid {
      grid-template-columns: 1fr;
    }
  }

  .platform-card {
    padding: 32px;
    border-radius: var(--radius-lg);
    text-align: left;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    transition: transform 0.2s;
  }

  .platform-card:hover {
    transform: translateY(-2px);
  }

  .platform-header {
    display: flex;
    align-items: center;
    gap: 16px;
    margin-bottom: 16px;
  }

  .platform-icon {
    width: 36px;
    height: 36px;
    color: var(--text-primary);
  }

  .platform-name {
    font-size: 1.2rem;
    font-weight: 700;
  }

  .platform-compat {
    font-size: 0.8rem;
    color: var(--text-muted);
  }

  .platform-notes {
    font-size: 0.92rem;
    color: var(--text-secondary);
    margin-bottom: 24px;
    line-height: 1.5;
  }

  .btn-download {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 14px 20px;
    border-radius: 14px;
    font-weight: 700;
    font-size: 0.95rem;
    transition: opacity 0.2s;
  }

  .btn-download:hover {
    opacity: 0.9;
  }

  .apple-btn {
    background: #ffffff;
    color: #000000;
  }

  .google-btn {
    background: linear-gradient(135deg, #38bdf8 0%, #0284c7 100%);
    color: #ffffff;
  }

  .support-footer-note {
    font-size: 0.92rem;
    color: var(--text-muted);
    margin-top: 16px;
  }

  .support-footer-note a {
    color: var(--accent-cyan);
    text-decoration: underline;
  }
</style>
