<script>
  let { onExploreFeatures = () => {} } = $props();
</script>

<header class="hero-section">
  <!-- Glow effect background -->
  <div class="hero-glow"></div>

  <div class="container hero-content">
    <div class="badge hero-badge">
      <span class="badge-dot"></span>
      <span>100% Offline & Private • Zero Trackers</span>
    </div>

    <h1 class="hero-title">
      Your spending balance, <br />
      <span class="text-gradient-cyan">purely on your terms.</span>
    </h1>

    <p class="hero-description">
      No account creation. No linking sensitive bank logins. No cloud harvesting. 
      <strong>Koti</strong> is an offline-first tracker built for lightning-fast logging, beautiful analytics, and absolute privacy.
    </p>

    <div class="hero-cta-group">
      <a href="#download" class="cta-badge apple-badge">
        <svg class="cta-icon" viewBox="0 0 24 24" fill="currentColor">
          <path d="M18.71 19.5c-.83 1.24-1.71 2.45-3.05 2.47-1.34.03-1.77-.79-3.29-.79-1.53 0-2 .77-3.27.82-1.31.05-2.3-1.32-3.14-2.53C4.25 17 2.94 12.45 4.7 9.39c.87-1.52 2.43-2.48 4.12-2.51 1.28-.02 2.5.87 3.29.87.78 0 2.26-1.07 3.81-.91.65.03 2.47.26 3.64 1.98-.09.06-2.17 1.28-2.15 3.81.03 3.02 2.65 4.03 2.68 4.04-.03.07-.42 1.44-1.38 2.83M15.97 6.37c.64-.78 1.08-1.86.96-2.95-1 .04-2.14.65-2.82 1.44-.59.68-1.12 1.77-.98 2.83 1.12.09 2.2-.54 2.84-1.32z"/>
        </svg>
        <div class="cta-text">
          <span class="cta-sub">Available on the</span>
          <span class="cta-main">App Store</span>
        </div>
      </a>

      <a href="#download" class="cta-badge google-badge">
        <svg class="cta-icon" viewBox="0 0 24 24" fill="currentColor">
          <path d="M3.609 1.814L13.792 12 3.61 22.186a2.235 2.235 0 0 1-.22-.963V2.777c0-.356.08-.687.22-.963zM15.207 13.414l2.585 2.586-13.018 7.516 10.433-10.102zM17.792 10.586l3.355 1.937c1.137.657 1.137 1.725 0 2.382l-3.355 1.937-2.378-2.378 2.378-2.378zM4.774.484l13.018 7.516-2.585 2.586L4.774.484z"/>
        </svg>
        <div class="cta-text">
          <span class="cta-sub">Get it on</span>
          <span class="cta-main">Google Play</span>
        </div>
      </a>
    </div>

    <!-- Interactive App UI Preview Card -->
    <div class="mockup-wrapper">
      <div class="mockup-phone glass">
        <!-- Status Bar -->
        <div class="phone-status">
          <span>9:41</span>
          <div class="status-icons">
            <span class="status-dot"></span>
            <span>5G</span>
          </div>
        </div>

        <!-- App Header in Mockup -->
        <div class="mockup-header">
          <div>
            <div class="mockup-greeting">Good evening,</div>
            <div class="mockup-balance-label">Total Balance</div>
          </div>
          <div class="mockup-badge-live">
            <span class="badge-dot"></span>
            <span>Private</span>
          </div>
        </div>

        <!-- Big Balance Display -->
        <div class="mockup-amount-card glass">
          <div class="amount-number">$8,450.00</div>
          <div class="amount-meta">
            <div class="meta-item income">
              <span class="meta-arrow">↑</span>
              <span>+$5,200.00 this month</span>
            </div>
            <div class="meta-item expense">
              <span class="meta-arrow">↓</span>
              <span>-$1,420.50 spent</span>
            </div>
          </div>
        </div>

        <!-- Quick Transactions List -->
        <div class="mockup-tx-section">
          <div class="tx-header">
            <span>Recent Activity</span>
            <span class="tx-all">View All</span>
          </div>

          <div class="tx-item">
            <div class="tx-icon-box groceries">🛒</div>
            <div class="tx-info">
              <div class="tx-title">Whole Foods Market</div>
              <div class="tx-date">Today, 2:45 PM • Groceries</div>
            </div>
            <div class="tx-val expense">-$84.20</div>
          </div>

          <div class="tx-item">
            <div class="tx-icon-box streaming">🎬</div>
            <div class="tx-info">
              <div class="tx-title">Netflix Subscription</div>
              <div class="tx-date">Yesterday • Entertainment</div>
            </div>
            <div class="tx-val expense">-$19.99</div>
          </div>

          <div class="tx-item">
            <div class="tx-icon-box salary">💼</div>
            <div class="tx-info">
              <div class="tx-title">Client Payment</div>
              <div class="tx-date">Oct 14 • Income</div>
            </div>
            <div class="tx-val income">+$2,400.00</div>
          </div>
        </div>
      </div>
    </div>
  </div>
</header>

<style>
  .hero-section {
    position: relative;
    padding: 80px 0 60px;
    text-align: center;
    overflow: hidden;
  }

  .hero-glow {
    position: absolute;
    top: -120px;
    left: 50%;
    transform: translateX(-50%);
    width: 600px;
    height: 400px;
    background: radial-gradient(circle, rgba(56, 189, 248, 0.18) 0%, rgba(52, 211, 153, 0.08) 50%, transparent 70%);
    filter: blur(80px);
    pointer-events: none;
    z-index: 0;
  }

  .hero-content {
    position: relative;
    z-index: 1;
    display: flex;
    flex-direction: column;
    align-items: center;
  }

  .hero-badge {
    margin-bottom: 24px;
    animation: fadeIn 0.8s ease;
  }

  .hero-title {
    font-size: clamp(2.4rem, 5.5vw, 4.2rem);
    font-weight: 800;
    line-height: 1.15;
    letter-spacing: -0.03em;
    margin-bottom: 24px;
    max-width: 840px;
  }

  .hero-description {
    font-size: clamp(1.05rem, 2vw, 1.25rem);
    color: var(--text-secondary);
    max-width: 680px;
    line-height: 1.6;
    margin-bottom: 36px;
  }

  .hero-cta-group {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: center;
    gap: 16px;
    margin-bottom: 60px;
  }

  .cta-badge {
    display: flex;
    align-items: center;
    gap: 14px;
    padding: 12px 24px;
    border-radius: 16px;
    background: rgba(255, 255, 255, 0.05);
    border: 1px solid var(--border);
    color: var(--text-primary);
    transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
  }

  .cta-badge:hover {
    background: rgba(255, 255, 255, 0.1);
    border-color: var(--border-glow);
    transform: translateY(-2px);
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
  }

  .cta-icon {
    width: 28px;
    height: 28px;
  }

  .cta-text {
    display: flex;
    flex-direction: column;
    text-align: left;
  }

  .cta-sub {
    font-size: 0.72rem;
    text-transform: uppercase;
    letter-spacing: 0.05em;
    color: var(--text-muted);
  }

  .cta-main {
    font-size: 1.1rem;
    font-weight: 700;
    letter-spacing: -0.01em;
  }

  /* Mockup Visual */
  .mockup-wrapper {
    width: 100%;
    max-width: 440px;
    perspective: 1000px;
  }

  .mockup-phone {
    border-radius: 36px;
    padding: 24px;
    box-shadow: 0 25px 60px -15px rgba(0, 0, 0, 0.7), 0 0 35px rgba(56, 189, 248, 0.12);
    border: 1px solid rgba(255, 255, 255, 0.12);
    text-align: left;
    background: linear-gradient(180deg, #13161f 0%, #0d0f15 100%);
  }

  .phone-status {
    display: flex;
    justify-content: space-between;
    font-size: 0.8rem;
    color: var(--text-muted);
    font-weight: 600;
    margin-bottom: 20px;
  }

  .status-dot {
    display: inline-block;
    width: 8px;
    height: 8px;
    background: var(--accent-emerald);
    border-radius: 50%;
    margin-right: 6px;
  }

  .mockup-header {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    margin-bottom: 20px;
  }

  .mockup-greeting {
    font-size: 0.85rem;
    color: var(--text-muted);
  }

  .mockup-balance-label {
    font-size: 1.1rem;
    font-weight: 700;
  }

  .mockup-badge-live {
    display: flex;
    align-items: center;
    gap: 6px;
    background: rgba(52, 211, 153, 0.12);
    color: var(--accent-emerald);
    padding: 4px 10px;
    border-radius: 99px;
    font-size: 0.75rem;
    font-weight: 600;
  }

  .mockup-amount-card {
    border-radius: 20px;
    padding: 20px;
    margin-bottom: 24px;
    background: rgba(255, 255, 255, 0.03);
  }

  .amount-number {
    font-size: 2.3rem;
    font-weight: 800;
    letter-spacing: -0.02em;
    margin-bottom: 12px;
  }

  .amount-meta {
    display: flex;
    gap: 16px;
    font-size: 0.8rem;
  }

  .meta-item {
    display: flex;
    align-items: center;
    gap: 4px;
    font-weight: 600;
  }

  .meta-item.income { color: var(--accent-emerald); }
  .meta-item.expense { color: #f87171; }

  .mockup-tx-section {
    display: flex;
    flex-direction: column;
    gap: 12px;
  }

  .tx-header {
    display: flex;
    justify-content: space-between;
    font-size: 0.85rem;
    font-weight: 600;
    color: var(--text-muted);
    margin-bottom: 4px;
  }

  .tx-all { color: var(--accent-cyan); cursor: pointer; }

  .tx-item {
    display: flex;
    align-items: center;
    gap: 14px;
    padding: 10px 14px;
    border-radius: 14px;
    background: rgba(255, 255, 255, 0.02);
    border: 1px solid rgba(255, 255, 255, 0.04);
  }

  .tx-icon-box {
    width: 38px;
    height: 38px;
    border-radius: 10px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 1.1rem;
    background: rgba(255, 255, 255, 0.06);
  }

  .tx-info {
    flex: 1;
  }

  .tx-title {
    font-size: 0.9rem;
    font-weight: 600;
  }

  .tx-date {
    font-size: 0.75rem;
    color: var(--text-muted);
  }

  .tx-val {
    font-size: 0.95rem;
    font-weight: 700;
  }

  .tx-val.expense { color: #f87171; }
  .tx-val.income { color: var(--accent-emerald); }

  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(8px); }
    to { opacity: 1; transform: translateY(0); }
  }
</style>
