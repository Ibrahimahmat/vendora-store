// VENDORA — accès public au catalogue (lecture seule, clé anon) + utilitaires d'affichage.
// Dépend de : supabase-js (UMD) et /js/config.js, chargés avant ce fichier.
(function () {
  const cfg = window.VENDORA_CONFIG || {};
  const configured = !!(cfg.SUPABASE_URL && cfg.SUPABASE_ANON_KEY && !/COLLER_ICI/.test(cfg.SUPABASE_ANON_KEY));
  const sb = configured && window.supabase ? window.supabase.createClient(cfg.SUPABASE_URL, cfg.SUPABASE_ANON_KEY) : null;

  // Colonnes listées explicitement : le visiteur n'a PAS le droit de lire file_path.
  const COLS = 'id,title,slug,short_description,description,image_url,gallery,regular_price,sale_price,currency,category,file_name,file_size_bytes,is_featured,created_at';

  const CATS = {
    software: { en: 'Software', fr: 'Logiciels' }, games: { en: 'Games', fr: 'Jeux' },
    video: { en: 'Video', fr: 'Vidéo' }, ui: { en: 'UI kit', fr: 'Kit UI' },
    archives: { en: 'Archive', fr: 'Archive' }, audio: { en: 'Audio', fr: 'Audio' }
  };

  const lang = () => (document.documentElement.lang === 'fr' ? 'fr' : 'en');
  const esc = s => String(s == null ? '' : s).replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
  const safeUrl = u => { try { const x = new URL(u, location.origin); return /^https?:$/.test(x.protocol) ? x.href : ''; } catch (e) { return ''; } };
  const imageUrl = v => {
    if (!v) return '';
    if (/^https?:\/\//i.test(v)) return safeUrl(v);
    if (/^[a-z][a-z0-9+.-]*:/i.test(v)) return '';   // autre schéma (javascript:, data:…) refusé
    return sb ? sb.storage.from('product-images').getPublicUrl(v).data.publicUrl : '';
  };
  const unitPrice = p => (p.sale_price != null ? Number(p.sale_price) : Number(p.regular_price));
  const money = (amount, currency) => {
    const cur = currency || 'XAF';
    if (cur === 'XAF' || cur === 'XOF')
      return new Intl.NumberFormat('fr-FR', { maximumFractionDigits: 0 }).format(amount).replace(/[\u202f\u00a0]/g, ' ') + ' FCFA';
    try { return new Intl.NumberFormat(lang() === 'fr' ? 'fr-FR' : 'en-US', { style: 'currency', currency: cur }).format(amount); }
    catch (e) { return amount + ' ' + cur; }
  };
  const size = bytes => {
    if (!bytes) return '';
    const u = lang() === 'fr' ? ['o', 'Ko', 'Mo', 'Go', 'To'] : ['B', 'KB', 'MB', 'GB', 'TB'];
    let v = Number(bytes), i = 0;
    while (v >= 1024 && i < u.length - 1) { v /= 1024; i++; }
    let s = v.toFixed(i >= 3 ? 2 : i === 2 ? 1 : 0).replace(/\.0+$|(\.\d)0$/, '$1');
    if (lang() === 'fr') s = s.replace('.', ',');
    return s + ' ' + u[i];
  };
  const ext = name => (name && name.includes('.')) ? name.split('.').pop().toUpperCase() : '';
  const catLabel = c => (CATS[c] ? CATS[c][lang()] : '');
  const slugFromUrl = () => {
    const q = new URLSearchParams(location.search).get('p');
    if (q) return q;
    const m = location.pathname.match(/^\/p\/([^/]+)/);
    return m ? decodeURIComponent(m[1]) : null;
  };

  async function listProducts() {
    if (!sb) return { data: [], error: 'config' };
    const r = await sb.from('products').select(COLS).eq('is_published', true)
      .order('is_featured', { ascending: false }).order('created_at', { ascending: false });
    if (r.error) console.error('[VENDORA] catalogue', r.error);
    return { data: r.data || [], error: r.error ? 'load' : null };
  }
  async function getProduct(slug) {
    if (!sb) return { data: null, error: 'config' };
    const r = await sb.from('products').select(COLS).eq('slug', slug).eq('is_published', true).maybeSingle();
    if (r.error) console.error('[VENDORA] produit', r.error);
    return { data: r.data || null, error: r.error ? 'load' : null };
  }

  window.VND = { sb, configured, esc, safeUrl, imageUrl, unitPrice, money, size, ext, catLabel, lang, slugFromUrl, listProducts, getProduct };
})();
