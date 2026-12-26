document.addEventListener('DOMContentLoaded', () => {
  // Theme Toggle (Light / Dark Mode matching AppTheme.lightTheme & AppTheme.darkTheme)
  const themeToggle = document.getElementById('themeToggle');
  const rootEl = document.documentElement;

  const applyTheme = (theme) => {
    if (theme === 'dark') {
      rootEl.setAttribute('data-theme', 'dark');
      if (themeToggle) {
        themeToggle.setAttribute('aria-pressed', 'true');
        themeToggle.setAttribute('aria-label', 'Aktifkan mode terang');
      }
    } else {
      rootEl.removeAttribute('data-theme');
      if (themeToggle) {
        themeToggle.setAttribute('aria-pressed', 'false');
        themeToggle.setAttribute('aria-label', 'Aktifkan mode gelap');
      }
    }
  };

  const savedTheme = localStorage.getItem('lavendera_theme');
  if (savedTheme) {
    applyTheme(savedTheme);
  } else if (window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches) {
    applyTheme('dark');
  }

  if (themeToggle) {
    themeToggle.addEventListener('click', () => {
      const isDark = rootEl.getAttribute('data-theme') === 'dark';
      const nextTheme = isDark ? 'light' : 'dark';
      applyTheme(nextTheme);
      localStorage.setItem('lavendera_theme', nextTheme);
    });
  }

  // Real-time greeting matching DashboardHeaderWidget._getGreeting()
  const greetingEl = document.getElementById('realGreeting');
  if (greetingEl) {
    const hour = new Date().getHours();
    let greeting = 'Selamat Malam';
    if (hour >= 4 && hour < 11) greeting = 'Selamat Pagi';
    else if (hour >= 11 && hour < 15) greeting = 'Selamat Siang';
    else if (hour >= 15 && hour < 18) greeting = 'Selamat Sore';
    greetingEl.textContent = greeting;
  }

  // Dynamic copyright year
  const yearEl = document.getElementById('year');
  if (yearEl) {
    yearEl.textContent = new Date().getFullYear();
  }

  // Mobile navigation toggle
  const menuToggle = document.getElementById('menuToggle');
  const navLinks = document.getElementById('navLinks');

  if (menuToggle && navLinks) {
    menuToggle.addEventListener('click', () => {
      const isOpen = navLinks.classList.toggle('open');
      menuToggle.setAttribute('aria-expanded', String(isOpen));
    });

    navLinks.querySelectorAll('a').forEach((link) => {
      link.addEventListener('click', () => {
        navLinks.classList.remove('open');
        menuToggle.setAttribute('aria-expanded', 'false');
      });
    });
  }

  // Interactive Phone Mockup: Outlet Switcher
  const outletData = {
    all: {
      sales: 'Rp 18.450.000',
      cash: 'Rp 16.920.000',
      orders: '342 <small>Pesanan</small>',
      active: '28 <small>Sedang Proses</small>',
      wait: '6',
      proc: '14',
      done: '8',
      pick: '311',
      cancel: '3',
    },
    pusat: {
      sales: 'Rp 10.250.000',
      cash: 'Rp 9.600.000',
      orders: '198 <small>Pesanan</small>',
      active: '16 <small>Sedang Proses</small>',
      wait: '4',
      proc: '8',
      done: '4',
      pick: '180',
      cancel: '2',
    },
    barat: {
      sales: 'Rp 8.200.000',
      cash: 'Rp 7.320.000',
      orders: '144 <small>Pesanan</small>',
      active: '12 <small>Sedang Proses</small>',
      wait: '2',
      proc: '6',
      done: '4',
      pick: '131',
      cancel: '1',
    },
  };

  const outletSwitcher = document.getElementById('outletSwitcher');
  if (outletSwitcher) {
    outletSwitcher.addEventListener('change', (e) => {
      const data = outletData[e.target.value] || outletData.all;
      document.getElementById('mockSales').textContent = data.sales;
      document.getElementById('mockCash').textContent = data.cash;
      document.getElementById('mockOrders').innerHTML = data.orders;
      document.getElementById('mockActive').innerHTML = data.active;
      document.getElementById('stWait').textContent = data.wait;
      document.getElementById('stProc').textContent = data.proc;
      document.getElementById('stDone').textContent = data.done;
      document.getElementById('stPick').textContent = data.pick;
      document.getElementById('stCancel').textContent = data.cancel;
    });
  }

  // Interactive Order Workflow Tabs
  const workflowSteps = [
    {
      tag: 'MENUNGGU KONFIRMASI',
      ticketBadge: 'Menunggu',
      color: 'amber',
      title: 'Input Pesanan Cepat di Meja Kasir',
      desc: 'Kasir memilih pelanggan, menimbang kiloan atau memilih layanan satuan, lalu menerapkan kode diskon jika ada. Total tagihan terhitung otomatis tanpa kalkulator.',
      points: [
        'Pilih layanan kiloan, satuan, atau ekspres',
        'Otomatis hitung potongan diskon promo',
        'Catat DP atau bayar lunas langsung di awal',
      ],
    },
    {
      tag: 'DIPROSES',
      ticketBadge: 'Diproses',
      color: 'blue',
      title: 'Pantau Cucian yang Sedang Dikerjakan',
      desc: 'Begitu dikonfirmasi, pesanan masuk ke antrean cuci & setrika. Staff dapat memperbarui status hanya dengan satu ketukan.',
      points: [
        'Tim produksi tahu prioritas cucian ekspres vs reguler',
        'Minimalkan risiko pakaian tertukar antar pelanggan',
        'Terpantau langsung oleh pemilik dari dashboard',
      ],
    },
    {
      tag: 'SELESAI',
      ticketBadge: 'Selesai',
      color: 'emerald',
      title: 'Cucian Rapi & Siap Diambil Pelanggan',
      desc: 'Setelah selesai dikemas, status berubah menjadi Selesai. Kasir langsung tahu cucian mana saja yang siap diserahkan saat pelanggan datang.',
      points: [
        'Cek sisa tagihan jika pelanggan baru bayar DP',
        'Konfirmasi pembayaran tunai, QRIS, atau transfer',
        'Daftar cucian siap ambil tersusun rapi',
      ],
    },
    {
      tag: 'DIAMBIL',
      ticketBadge: 'Diambil',
      color: 'indigo',
      title: 'Pesanan Tuntas & Omset Masuk Laporan',
      desc: 'Saat cucian diserahkan dan pembayaran lunas, transaksi otomatis tercatat ke laporan keuangan dan statistik penjualan outlet.',
      points: [
        'Riwayat order tersimpan di profil pelanggan',
        'Laporan kas diterima terhitung akurat per metode bayar',
        'Siap diaudit kapan saja dengan filter tanggal',
      ],
    },
  ];

  const wfTabs = document.querySelectorAll('.wf-tab');
  const wfTag = document.getElementById('wfTag');
  const wfTitle = document.getElementById('wfTitle');
  const wfDesc = document.getElementById('wfDesc');
  const wfPoints = document.getElementById('wfPoints');
  const wfTicketBadge = document.getElementById('wfTicketBadge');

  wfTabs.forEach((tab) => {
    tab.addEventListener('click', () => {
      const idx = Number(tab.dataset.step);
      const step = workflowSteps[idx];
      if (!step) return;

      wfTabs.forEach((t) => {
        t.classList.remove('active');
        t.setAttribute('aria-selected', 'false');
      });
      tab.classList.add('active');
      tab.setAttribute('aria-selected', 'true');

      wfTag.textContent = step.tag;
      wfTag.className = `wf-status-tag ${step.color}`;
      wfTicketBadge.textContent = step.ticketBadge;
      wfTicketBadge.className = `wf-ticket-pill ${step.color}`;
      wfTitle.textContent = step.title;
      wfDesc.textContent = step.desc;
      wfPoints.innerHTML = step.points.map((pt) => `<li>${pt}</li>`).join('');
    });
  });

  // Billing Cycle Toggle (Bulanan / Tahunan)
  const billingBtns = document.querySelectorAll('.billing-btn');
  const priceAmounts = document.querySelectorAll('.price-amount[data-monthly]');
  const pricePeriods = document.querySelectorAll('.price-period[data-monthly]');

  billingBtns.forEach((btn) => {
    btn.addEventListener('click', () => {
      const cycle = btn.dataset.cycle;
      if (!cycle) return;

      billingBtns.forEach((b) => {
        const isActive = b === btn;
        b.classList.toggle('active', isActive);
        b.setAttribute('aria-pressed', String(isActive));
      });

      priceAmounts.forEach((el) => {
        const val = el.dataset[cycle];
        if (val) el.textContent = val;
      });

      pricePeriods.forEach((el) => {
        const val = el.dataset[cycle];
        if (val) el.textContent = val;
      });
    });
  });

  // FAQ Accordion
  const faqItems = document.querySelectorAll('.faq-item');
  faqItems.forEach((item) => {
    const btn = item.querySelector('.faq-question');
    const answer = item.querySelector('.faq-answer');
    if (!btn || !answer) return;

    btn.addEventListener('click', () => {
      const isOpen = item.classList.contains('open');

      faqItems.forEach((other) => {
        other.classList.remove('open');
        const otherBtn = other.querySelector('.faq-question');
        const otherAns = other.querySelector('.faq-answer');
        if (otherBtn) otherBtn.setAttribute('aria-expanded', 'false');
        if (otherAns) otherAns.style.maxHeight = null;
      });

      if (!isOpen) {
        item.classList.add('open');
        btn.setAttribute('aria-expanded', 'true');
        answer.style.maxHeight = `${answer.scrollHeight}px`;
      }
    });
  });

  // Demo Request Form
  const demoForm = document.getElementById('demoForm');
  const formFeedback = document.getElementById('formFeedback');
  if (demoForm && formFeedback) {
    demoForm.addEventListener('submit', (e) => {
      e.preventDefault();
      const business = document.getElementById('businessName').value.trim();
      const wa = document.getElementById('whatsappNumber').value.trim();
      if (!business || !wa) return;

      formFeedback.textContent = `Terima kasih! Permintaan demo untuk "${business}" telah dicatat. Tim Lavendera akan menghubungi ${wa} segera.`;
      demoForm.reset();
    });
  }
});
