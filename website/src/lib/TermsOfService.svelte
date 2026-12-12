<script>
  let { onBack = () => {} } = $props();
</script>

<div class="legal-page container">
  <button class="back-link" onclick={onBack}>
    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M19 12H5M12 19l-7-7 7-7"/></svg>
    <span>Back to Home</span>
  </button>

  <div class="legal-card glass">
    <div class="badge">Legal Terms & Agreement</div>
    <h1 class="legal-title">Terms of Service for Koti</h1>
    <p class="legal-meta">Effective Date: October 17, 2026 • Last Updated: October 17, 2026</p>

    <div class="legal-body">
      <p>
        Welcome to <strong>Koti</strong> ("the App"), developed by Ritom ("we", "us", or "our"). By downloading, installing, or using Koti, you agree to be bound by these Terms of Service ("Terms"). If you do not agree with these Terms, please do not use the App.
      </p>

      <h2>1. License & Permitted Use</h2>
      <p>
        We grant you a personal, non-exclusive, non-transferable, revocable license to use the App on mobile devices you own or control, strictly for personal, non-commercial financial record keeping, subject to these Terms and the applicable terms of the Apple App Store or Google Play Store.
      </p>

      <h2>2. No Financial, Legal, or Tax Advice</h2>
      <p>
        Koti is an organizational utility designed to assist users in tracking personal expenses and balances.
      </p>
      <ul>
        <li>Koti does <strong>NOT</strong> provide financial, legal, tax, or investment advice.</li>
        <li>All calculations, charts, and metrics are derived strictly from data entered manually by the user. You remain solely responsible for the verification and accuracy of your financial records.</li>
      </ul>

      <h2>3. Offline Storage & User Backup Responsibility</h2>
      <p>
        Koti operates entirely offline without remote servers.
      </p>
      <ul>
        <li>We do not possess or host copies of your data.</li>
        <li><strong>You are solely responsible for creating regular backups</strong> using the built-in "Export Backup" feature in Settings. We cannot recover lost data resulting from device damage, uninstallation, operating system updates, or device replacement.</li>
      </ul>

      <h2>4. Intellectual Property</h2>
      <p>
        All design, user interfaces, visual artwork, source code, logos, and materials related to Koti are the exclusive intellectual property of the developer and are protected by applicable intellectual property and copyright laws.
      </p>

      <h2>5. Disclaimer of Warranties</h2>
      <p>
        THE APP IS PROVIDED ON AN "AS IS" AND "AS AVAILABLE" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE, OR ACCURACY.
      </p>

      <h2>6. Limitation of Liability</h2>
      <p>
        TO THE MAXIMUM EXTENT PERMITTED BY APPLICABLE LAW, IN NO EVENT SHALL THE DEVELOPER BE LIABLE FOR ANY INDIRECT, INCIDENTAL, SPECIAL, CONSEQUENTIAL, OR PUNITIVE DAMAGES, OR FOR LOSS OF PROFITS OR DATA ARISING OUT OF YOUR USE OF OR INABILITY TO USE THE APP.
      </p>

      <h2>7. Contact Information</h2>
      <p>
        If you have any questions or require support regarding these Terms, please reach out to:
      </p>
      <div class="contact-box glass">
        <div><strong>Developer:</strong> Ritom</div>
        <div><strong>Email:</strong> <a href="mailto:me@ritom.in">me@ritom.in</a></div>
        <div><strong>Website:</strong> <a href="https://koti.app">https://koti.app</a></div>
      </div>
    </div>
  </div>
</div>

<style>
  .legal-page {
    padding: 40px 24px 100px;
    max-width: 860px;
  }

  .back-link {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    color: var(--accent-cyan);
    font-weight: 600;
    font-size: 0.95rem;
    margin-bottom: 24px;
    padding: 8px 12px;
    border-radius: 8px;
    background: rgba(56, 189, 248, 0.08);
  }

  .back-link:hover {
    background: rgba(56, 189, 248, 0.16);
  }

  .legal-card {
    padding: clamp(32px, 6vw, 56px);
    border-radius: var(--radius-xl);
  }

  .legal-title {
    font-size: clamp(2rem, 4vw, 2.8rem);
    font-weight: 800;
    margin: 16px 0 8px;
    letter-spacing: -0.02em;
  }

  .legal-meta {
    color: var(--text-muted);
    font-size: 0.9rem;
    margin-bottom: 32px;
  }

  .legal-body {
    line-height: 1.7;
    color: var(--text-secondary);
  }

  .legal-body h2 {
    color: var(--text-primary);
    font-size: 1.35rem;
    margin: 36px 0 16px;
    padding-bottom: 8px;
    border-bottom: 1px solid var(--border);
  }

  .legal-body p {
    margin-bottom: 16px;
  }

  .legal-body ul {
    margin: 0 0 20px 24px;
  }

  .legal-body li {
    margin-bottom: 10px;
  }

  .legal-body strong {
    color: var(--text-primary);
  }

  .contact-box {
    margin-top: 20px;
    padding: 20px;
    border-radius: var(--radius-md);
    display: flex;
    flex-direction: column;
    gap: 8px;
  }

  .contact-box a {
    color: var(--accent-cyan);
    text-decoration: underline;
  }
</style>
