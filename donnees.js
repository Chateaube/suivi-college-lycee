// Accès aux données : Supabase en ligne, ou mode démonstration (données d'exemple gardées dans ce navigateur)
// quand le site n'est pas encore relié à Supabase ou avec ?demo dans l'adresse.
(function () {
  const C = window.CONFIG || {};
  const demo = !C.supabaseUrl || !C.supabaseCle || /[?&]demo\b/.test(location.search);

  function trierPar(champ) { return (a, b) => (a[champ] ?? 0) - (b[champ] ?? 0) || String(a.id).localeCompare(String(b.id)); }

  // ---------------------------------------------------------------- Supabase
  function supabaseBackend() {
    const sb = window.supabase.createClient(C.supabaseUrl, C.supabaseCle);
    async function ok(p) {
      const { data, error } = await p;
      if (error) throw new Error(error.message);
      return data;
    }
    async function tout(table, ordre) {
      // lecture par pages de 1000 lignes (limite par défaut de Supabase)
      let res = [], de = 0;
      for (;;) {
        const page = await ok(sb.from(table).select("*").order(ordre).range(de, de + 999));
        res = res.concat(page);
        if (page.length < 1000) return res;
        de += 1000;
      }
    }
    return {
      demo: false,
      async session() { const { data } = await sb.auth.getSession(); return data.session; },
      onAuth(fn) { sb.auth.onAuthStateChange((evt, session) => fn(evt, session)); },
      async connexion(email, mdp) { await ok(sb.auth.signInWithPassword({ email, password: mdp })); },
      async deconnexion() { await sb.auth.signOut(); },
      async oubli(email) {
        await ok(sb.auth.resetPasswordForEmail(email, { redirectTo: location.origin + location.pathname }));
      },
      async nouveauMotDePasse(mdp) { await ok(sb.auth.updateUser({ password: mdp })); },
      async charger() {
        const [classes, matieres, chapitres, vacances] = await Promise.all([
          tout("classes", "ordre"), tout("matieres", "ordre"), tout("chapitres", "ordre"), tout("vacances", "debut")]);
        return { classes, matieres, chapitres, vacances };
      },
      async modifier(table, id, champs, cle = "id") {
        return ok(sb.from(table).update(champs).eq(cle, id).select().single());
      },
      async ajouter(table, ligne) { return ok(sb.from(table).insert(ligne).select().single()); },
      async supprimer(table, id) { await ok(sb.from(table).delete().eq("id", id)); }
    };
  }

  // ---------------------------------------------------------------- démonstration
  function demoBackend() {
    const CLE = "suivi-demo-v1";
    let base = null;
    function lire() {
      if (base) return base;
      try { base = JSON.parse(localStorage.getItem(CLE)); } catch (e) { base = null; }
      return base;
    }
    function ecrire() { try { localStorage.setItem(CLE, JSON.stringify(base)); } catch (e) { /* navigation privée */ } }
    let id = Date.now();
    const auteur = "demo@ecole";
    function horodater(table, l) {
      if (table !== "chapitres") return l;
      l.maj_le = new Date().toISOString();
      l.maj_par = auteur;
      if (l.etat === "termine" && !l.termine_le) l.termine_le = Calcul.iso(Calcul.aujourdhui());
      if (l.etat !== "termine") l.termine_le = null;
      return l;
    }
    return {
      demo: true,
      async session() { return { user: { email: "démonstration" } }; },
      onAuth() {},
      async connexion() {}, async deconnexion() { localStorage.removeItem(CLE); base = null; location.reload(); },
      async oubli() {}, async nouveauMotDePasse() {},
      async charger() {
        if (!lire()) {
          const r = await fetch("demo.json");
          base = await r.json();
          ecrire();
        }
        return JSON.parse(JSON.stringify(base));
      },
      async modifier(table, cle_val, champs, cle = "id") {
        const l = lire()[table].find(x => x[cle] === cle_val);
        if (!l) throw new Error("introuvable");
        Object.assign(l, champs);
        horodater(table, l);
        ecrire();
        return JSON.parse(JSON.stringify(l));
      },
      async ajouter(table, ligne) {
        const l = Object.assign({ id: "d" + (id++) }, ligne);
        if (table === "chapitres") Object.assign(l, { detail: l.detail || "", semaines: l.semaines || 1, etat: l.etat || "a_faire" });
        if (table === "matieres") l.professeur = l.professeur || "";
        horodater(table, l);
        lire()[table].push(l);
        ecrire();
        return JSON.parse(JSON.stringify(l));
      },
      async supprimer(table, cle_val) {
        const b = lire();
        b[table] = b[table].filter(x => x.id !== cle_val);
        if (table === "matieres") b.chapitres = b.chapitres.filter(c => c.matiere_id !== cle_val);
        ecrire();
      }
    };
  }

  window.Donnees = demo ? demoBackend() : supabaseBackend();
  window.Donnees.trierPar = trierPar;
})();
