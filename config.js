// ============================================================
// KONFIGURASI SUPABASE (sinkron HP <-> laptop)
// Isi 2 nilai di bawah dari Supabase: tombol "Connect" di atas dashboard
// (atau Project Settings -> API Keys).
//
// Kunci "anon" / "publishable" AMAN ditaruh di sini karena data dilindungi
// Row Level Security + login. JANGAN PERNAH isi kunci "service_role" / "secret".
// ============================================================
window.BIMA_CONFIG = {
  supabaseUrl: '',   // contoh: 'https://abcdefghijkl.supabase.co'
  supabaseKey: ''    // contoh: 'sb_publishable_xxxxx' atau 'eyJhbGciOi...'
};
