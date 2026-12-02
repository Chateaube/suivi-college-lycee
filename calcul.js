// Calculs d'avancement (sans accès aux données : testables seuls).
(function () {
  const JOUR = 86400000;

  function date(s) {
    const [a, m, j] = String(s).slice(0, 10).split("-").map(Number);
    return new Date(Date.UTC(a, m - 1, j));
  }
  function iso(d) { return d.toISOString().slice(0, 10); }
  function aujourdhui() { const n = new Date(); return new Date(Date.UTC(n.getFullYear(), n.getMonth(), n.getDate())); }

  // jours de classe (lundi à vendredi, hors vacances) entre deux dates incluses
  function joursDeClasse(debut, fin, vacances) {
    let n = 0;
    const v = vacances.map(x => [date(x.debut).getTime(), date(x.fin).getTime()]);
    for (let t = debut.getTime(); t <= fin.getTime(); t += JOUR) {
      const j = new Date(t).getUTCDay();
      if (j === 0 || j === 6) continue;
      if (v.some(([a, b]) => t >= a && t <= b)) continue;
      n++;
    }
    return n;
  }

  // part du programme qu'il faudrait avoir faite à cette date pour finir à fin_programme (0 à 100)
  function attendu(classe, vacances, ce_jour) {
    const d = date(classe.rentree), f = date(classe.fin_programme), j = ce_jour || aujourdhui();
    if (j < d) return 0;
    if (j >= f) return 100;
    const total = joursDeClasse(d, f, vacances);
    return total ? Math.round(100 * joursDeClasse(d, j, vacances) / total) : 0;
  }

  // part faite : chapitres terminés, plus la moitié de ceux en cours, pondérés par leur nombre de semaines
  function fait(chapitres, jusqua) {
    let tot = 0, ok = 0;
    for (const c of chapitres) {
      const p = Number(c.semaines) || 1;
      tot += p;
      if (jusqua) {
        if (c.etat === "termine" && c.termine_le && date(c.termine_le) <= jusqua) ok += p;
      } else if (c.etat === "termine") ok += p;
      else if (c.etat === "en_cours") ok += p / 2;
    }
    return tot ? Math.round(100 * ok / tot) : 0;
  }

  function situation(faitPct, attenduPct) {
    const e = faitPct - attenduPct;
    if (attenduPct < 5 || e >= -5) return { cle: "ok", texte: e > 10 ? "En avance" : "Dans les temps" };
    if (e >= -15) return { cle: "moyen", texte: "Léger retard" };
    return { cle: "retard", texte: "Retard" };
  }

  function derniereMaj(chapitres) {
    let m = null;
    for (const c of chapitres) if (c.maj_par && (!m || c.maj_le > m.maj_le)) m = c;
    return m;
  }

  function ilYA(ts, ce_jour) {
    if (!ts) return "jamais";
    const j = Math.floor(((ce_jour || new Date()).getTime() - new Date(ts).getTime()) / JOUR);
    if (j <= 0) return "aujourd’hui";
    if (j === 1) return "hier";
    if (j < 14) return `il y a ${j} jours`;
    if (j < 60) return `il y a ${Math.round(j / 7)} semaines`;
    return `il y a ${Math.round(j / 30)} mois`;
  }

  function joursDepuis(ts, ce_jour) {
    return ts ? Math.floor(((ce_jour || new Date()).getTime() - new Date(ts).getTime()) / JOUR) : Infinity;
  }

  window.Calcul = { date, iso, aujourdhui, joursDeClasse, attendu, fait, situation, derniereMaj, ilYA, joursDepuis };
})();
