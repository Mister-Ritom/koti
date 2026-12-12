<script>
  let { onBack = () => {} } = $props();
</script>

<div class="legal-page container">
  <button class="back-link" onclick={onBack}>
    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M19 12H5M12 19l-7-7 7-7"/></svg>
    <span>Back to Home</span>
  </button>

  <div class="legal-card glass">
    <div class="badge">Privacy First Architecture</div>
    <h1 class="legal-title">Privacy Policy for Koti</h1>
    <p class="legal-meta">Effective Date: October 17, 2026 • Last Updated: October 17, 2026</p>

    <div class="legal-body">
      <p>
        Thank you for choosing <strong>Koti</strong> ("we", "our", or "us"). We believe that your personal and financial transactions belong exclusively to you. This Privacy Policy details our offline-first architecture and how we treat your data.
      </p>

      <h2>1. The Core Guarantee: Offline & Private by Design</h2>
      <p>Koti is engineered as an <strong>offline-first, client-only application</strong>:</p>
      <ul>
        <li><strong>No External Servers:</strong> We do not operate, host, or communicate with remote servers that collect, track, or process your personal information.</li>
        <li><strong>Local Storage Only:</strong> All accounts, balance records, transactions, merchant names, categories, notes, and currency settings stay strictly on your local device inside an encrypted SQLite database.</li>
        <li><strong>No Account Needed:</strong> You do not need to provide an email, phone number, username, or password to use Koti.</li>
      </ul>

      <h2>2. Information We Do NOT Collect</h2>
      <p>Unlike conventional financial trackers, Koti:</p>
      <ul>
        <li><strong>Does NOT</strong> collect names, email addresses, phone numbers, or contacts.</li>
        <li><strong>Does NOT</strong> connect to your bank accounts, credit cards, or external financial APIs.</li>
        <li><strong>Does NOT</strong> track your GPS location.</li>
        <li><strong>Does NOT</strong> track, sell, or monetize your spending habits or behavioral data.</li>
        <li><strong>Does NOT</strong> integrate third-party advertising SDKs or analytics trackers.</li>
      </ul>

      <h2>3. Device Permissions & Security</h2>
      <p>Koti requests minimal permissions, strictly to enable features on your device:</p>
      <ul>
        <li><strong>Biometrics (Face ID / Touch ID / Fingerprint):</strong> Used exclusively to unlock the app locally. Biometric authentication is handled exclusively by your operating system’s secure hardware enclave (iOS Secure Enclave / Android BiometricPrompt). Koti never has access to, nor does it store, your actual biometric templates.</li>
        <li><strong>Photo Library & File Storage:</strong> Used only when you explicitly choose to export or import your financial history as a JSON backup file, or attach an image receipt to a transaction.</li>
        <li><strong>Camera:</strong> Used only if you choose to take a photo of a receipt directly within the app. Images remain stored locally on your device.</li>
      </ul>

      <h2>4. Data Backup, Export, and Ownership</h2>
      <p>
        You retain 100% ownership and sovereignty over your data:
      </p>
      <ul>
        <li>You can export a full, human-readable backup of your transactions, accounts, and settings as a standard <code>.json</code> file at any time from <em>Settings &gt; Data &amp; Privacy &gt; Export Backup</em>.</li>
        <li>If you choose to share this backup file (e.g., via AirDrop, email, or cloud drive), that transmission is subject to the security and privacy policies of the transport provider you select.</li>
      </ul>

      <h2>5. Children’s Privacy</h2>
      <p>
        Because Koti collects no personal data from any user, we do not knowingly solicit or collect data from children under 13 (or the legal age in your territory).
      </p>

      <h2>6. Contact Us</h2>
      <p>
        If you have any questions or feedback regarding this Privacy Policy, please contact:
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

  .legal-body code {
    font-family: var(--font-mono);
    background: rgba(255, 255, 255, 0.08);
    padding: 2px 6px;
    border-radius: 4px;
    color: var(--accent-cyan);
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
