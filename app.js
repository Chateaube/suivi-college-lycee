// Suivi des programmes · collège-lycée Chateaubriand
(function () {
  const D = window.Donnees, K = window.Calcul, C = window.CONFIG;
  const app = document.getElementById("app");
  let S = null;          // données : classes, matieres, chapitres, vacances
  let moi = "";          // e-mail de la personne connectée

  const ETATS = { a_faire: "À faire", en_cours: "En cours", termine: "Terminé" };
  const MOIS = ["janv.", "févr.", "mars", "avr.", "mai", "juin", "juil.", "août", "sept.", "oct.", "nov.", "déc."];

  // ------------------------------------------------------------------ outils
  const esc = s => String(s ?? "").replace(/[&<>"']/g, c => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
  function dateCourte(s) { if (!s) return ""; const d = K.date(s); return `${d.getUTCDate()} ${MOIS[d.getUTCMonth()]}`; }
  function dateLongue(d) {
    return d.toLocaleDateString("fr-FR", { weekday: "long", day: "numeric", month: "long", year: "numeric" });
  }
  function toast(msg, erreur) {
    const t = document.getElementById("toast");
    t.textContent = msg; t.className = "toast" + (erreur ? " erreur" : ""); t.hidden = false;
    clearTimeout(toast.t); toast.t = setTimeout(() => { t.hidden = true; }, erreur ? 6000 : 2200);
  }
  async function essayer(fn) {
    try { return await fn(); } catch (e) { toast("Pas enregistré : " + e.message, true); throw e; }
  }
  const classe = id => S.classes.find(c => c.id === id);
  const matiere = id => S.matieres.find(m => m.id === id);
  const matieresDe = cid => S.matieres.filter(m => m.classe_id === cid).sort(D.trierPar("ordre"));
  const chapitresDe = mid => S.chapitres.filter(c => c.matiere_id === mid).sort(D.trierPar("ordre"));
  function remplacer(table, l) { const i = S[table].findIndex(x => x.id === l.id); if (i >= 0) S[table][i] = l; else S[table].push(l); }

  function bilanMatiere(m) {
    const ch = chapitresDe(m.id), cl = classe(m.classe_id);
    const f = K.fait(ch), a = K.attendu(cl, S.vacances);
    const encours = ch.find(c => c.etat === "en_cours");
    const prochain = ch.find(c => c.etat === "a_faire");
    const maj = K.derniereMaj(ch);
    return { ch, fait: f, attendu: a, sit: K.situation(f, a), encours, prochain, maj,
             termines: ch.filter(c => c.etat === "termine").length };
  }

  function barre(f, a, cle) {
    return `<div class="barre" title="Fait ${f} % · attendu ${a} %"><div class="rempli ${cle}" style="width:${f}%"></div>
            <div class="repere" style="left:${a}%"></div></div>`;
  }

  // ------------------------------------------------------------------ connexion
  function vueConnexion(recuperation) {
    document.getElementById("menu").hidden = true;
    document.getElementById("compte").hidden = true;
    if (recuperation) {
      app.innerHTML = `<section class="carte connexion"><h1>Nouveau mot de passe</h1>
        <form id="f-mdp"><label>Nouveau mot de passe<input type="password" name="mdp" minlength="8" required autocomplete="new-password"></label>
        <button class="principal">Enregistrer</button></form></section>`;
      document.getElementById("f-mdp").onsubmit = async ev => {
        ev.preventDefault();
        await essayer(() => D.nouveauMotDePasse(ev.target.mdp.value));
        toast("Mot de passe changé."); location.hash = "#/"; demarrer();
      };
      return;
    }
    app.innerHTML = `<section class="carte connexion">
      <h1>Suivi des programmes</h1><p class="gris">Collège-lycée · réservé à l’équipe de direction</p>
      <form id="f-cnx">
        <label>Adresse e-mail<input type="email" name="email" required autocomplete="username"></label>
        <label>Mot de passe<input type="password" name="mdp" required autocomplete="current-password"></label>
        <button class="principal">Se connecter</button>
        <button type="button" class="lien" id="oubli">Mot de passe oublié ?</button>
      </form></section>`;
    const f = document.getElementById("f-cnx");
    f.onsubmit = async ev => {
      ev.preventDefault();
      try { await D.connexion(f.email.value.trim(), f.mdp.value); await demarrer(); }
      catch (e) { toast(/invalid/i.test(e.message) ? "Adresse ou mot de passe incorrect."
        : /fetch|network/i.test(e.message) ? "Connexion impossible : vérifiez internet et réessayez." : e.message, true); }
    };
    document.getElementById("oubli").onclick = async () => {
      if (!f.email.value) { toast("Indiquez d’abord votre adresse e-mail.", true); return; }
      await essayer(() => D.oubli(f.email.value.trim()));
      toast("Un lien pour choisir un nouveau mot de passe a été envoyé.");
    };
  }

  // ------------------------------------------------------------------ tableau de bord
  function vueAccueil() {
    const aujour = K.aujourdhui();
    let h = `<div class="titre-page"><h1>Tableau de bord</h1>
      <p class="gris">${esc(dateLongue(new Date()))} · le trait noir indique où il faudrait en être aujourd’hui pour finir le programme à temps</p></div>`;
    for (const cl of [...S.classes].sort(D.trierPar("ordre"))) {
      const mats = matieresDe(cl.id);
      const a = K.attendu(cl, S.vacances, aujour);
      const avecProf = mats.some(m => m.professeur);
      h += `<section class="carte"><div class="entete-carte"><h2>${esc(cl.libelle)}</h2>
        <span class="gris">fin du programme le ${esc(dateCourte(cl.fin_programme))} · attendu aujourd’hui : ${a} %</span>
        <a class="petit-lien" href="#/bilan/${encodeURIComponent(cl.id)}">Bilan trimestriel</a></div>
        <div class="defile"><table class="tableau"><thead><tr><th>Matière</th>${avecProf ? "<th>Professeur</th>" : ""}
        <th>Avancement</th><th class="nb">Fait / attendu</th><th>Situation</th><th>Chapitre en cours</th><th>Dernière mise à jour</th></tr></thead><tbody>`;
      for (const m of mats) {
        const b = bilanMatiere(m);
        const vieux = K.joursDepuis(b.maj && b.maj.maj_le) > (C.joursSansNouvelles || 21);
        const cours = b.encours ? esc(b.encours.titre)
          : b.prochain ? `<span class="gris">prochain : ${esc(b.prochain.titre)}</span>` : `<span class="gris">programme terminé</span>`;
        h += `<tr class="cliquable" data-href="#/matiere/${encodeURIComponent(m.id)}">
          <td><a href="#/matiere/${encodeURIComponent(m.id)}">${esc(m.nom)}</a></td>${avecProf ? `<td>${esc(m.professeur)}</td>` : ""}
          <td>${barre(b.fait, b.attendu, b.sit.cle)}</td><td class="nb">${b.fait} % / ${b.attendu} %</td>
          <td><span class="pastille ${b.sit.cle}">${b.sit.texte}</span></td><td>${cours}</td>
          <td class="${vieux ? "alerte" : ""}">${esc(K.ilYA(b.maj && b.maj.maj_le))}</td></tr>`;
      }
      if (!mats.length) h += `<tr><td colspan="7" class="gris">Aucune matière : ajoutez-en dans Réglages.</td></tr>`;
      h += `</tbody></table></div></section>`;
    }
    if (!S.classes.length) h += `<section class="carte"><p>Aucune classe pour l’instant. Lancez les scripts SQL dans Supabase (voir le guide).</p></section>`;
    h += `<p class="gris legende">Fait = chapitres terminés, plus la moitié de ceux en cours, en tenant compte du nombre de semaines de chaque chapitre.
      Dans les temps : écart de 5 points au plus · léger retard : jusqu’à 15 points · retard : au-delà. La date de dernière mise à jour
      passe en rouge après ${C.joursSansNouvelles || 21} jours sans nouvelles.</p>`;
    app.innerHTML = h;
  }

  // ------------------------------------------------------------------ une matière
  function vueMatiere(mid) {
    const m = matiere(mid);
    if (!m) { app.innerHTML = `<section class="carte"><p>Matière introuvable.</p><a href="#/">Retour</a></section>`; return; }
    const cl = classe(m.classe_id), b = bilanMatiere(m);
    let h = `<p class="fil"><a href="#/">Tableau de bord</a> › ${esc(cl.libelle)}</p>
      <div class="titre-page"><h1>${esc(m.nom)} · ${esc(cl.libelle)}</h1>
      <div class="resume">${barre(b.fait, b.attendu, b.sit.cle)}<span>${b.fait} % fait · ${b.attendu} % attendu</span>
      <span class="pastille ${b.sit.cle}">${b.sit.texte}</span><span class="gris">${b.termines} chapitre(s) terminé(s) sur ${b.ch.length}</span></div></div>
      <section class="carte"><p class="gris aide">Rangez les chapitres dans l’ordre choisi par le professeur avec les flèches, puis indiquez où il en est.
      La date de fin se met toute seule (modifiable). « Semaines » donne plus de poids aux longs chapitres.</p>
      <div class="defile"><table class="tableau chapitres"><thead><tr><th class="nb">#</th><th></th><th>Chapitre</th><th>État</th>
      <th>Terminé le</th><th class="nb">Semaines</th><th></th></tr></thead><tbody>`;
    b.ch.forEach((c, i) => {
      h += `<tr data-id="${esc(c.id)}" class="etat-${c.etat}">
        <td class="nb gris">${i + 1}</td>
        <td class="fleches"><button class="icone" data-act="monter" ${i === 0 ? "disabled" : ""} title="Monter" aria-label="Monter">▲</button>
            <button class="icone" data-act="descendre" ${i === b.ch.length - 1 ? "disabled" : ""} title="Descendre" aria-label="Descendre">▼</button></td>
        <td><div class="titre-chap" data-act="renommer" title="Cliquer pour modifier">${esc(c.titre)}</div>
            ${c.detail ? `<div class="detail">${esc(c.detail)}</div>` : ""}</td>
        <td><div class="segments" role="group">${Object.entries(ETATS).map(([k, v]) =>
          `<button data-act="etat" data-etat="${k}" class="${c.etat === k ? "actif " + k : ""}">${v}</button>`).join("")}</div></td>
        <td>${c.etat === "termine" ? `<input type="date" data-act="date" value="${esc(c.termine_le || "")}">` : ""}</td>
        <td class="nb"><input type="number" min="0.5" step="0.5" data-act="semaines" value="${esc(c.semaines)}" class="court"></td>
        <td><button class="icone discret" data-act="supprimer" title="Supprimer" aria-label="Supprimer">✕</button></td></tr>`;
    });
    h += `</tbody></table></div>
      <form id="f-ajout" class="ajout"><input name="titre" placeholder="Ajouter un chapitre…" required>
      <input name="detail" placeholder="Précisions (facultatif)"><button class="principal">Ajouter</button></form></section>`;
    app.innerHTML = h;

    app.querySelector("tbody").onclick = async ev => {
      const btn = ev.target.closest("[data-act]"); if (!btn) return;
      const tr = btn.closest("tr"), id = tr.dataset.id, c = S.chapitres.find(x => x.id === id);
      const act = btn.dataset.act;
      if (act === "etat") {
        if (c.etat === btn.dataset.etat) return;
        remplacer("chapitres", await essayer(() => D.modifier("chapitres", id, { etat: btn.dataset.etat, termine_le: null })));
        vueMatiere(mid);
      } else if (act === "monter" || act === "descendre") {
        const liste = chapitresDe(mid), i = liste.findIndex(x => x.id === id), j = act === "monter" ? i - 1 : i + 1;
        if (j < 0 || j >= liste.length) return;
        // renuméroter toute la liste (les ordres d'origine peuvent avoir des doublons)
        [liste[i], liste[j]] = [liste[j], liste[i]];
        const changes = liste.map((x, k) => [x, k]).filter(([x, k]) => x.ordre !== k);
        await essayer(async () => { for (const [x, k] of changes) remplacer("chapitres", await D.modifier("chapitres", x.id, { ordre: k })); });
        vueMatiere(mid);
      } else if (act === "renommer") {
        const t = prompt("Titre du chapitre :", c.titre);
        if (t === null || !t.trim() || t.trim() === c.titre) return;
        const d = prompt("Précisions (facultatif) :", c.detail || "");
        remplacer("chapitres", await essayer(() => D.modifier("chapitres", id, { titre: t.trim(), detail: (d ?? c.detail ?? "").trim() })));
        vueMatiere(mid);
      } else if (act === "supprimer") {
        if (!confirm(`Supprimer le chapitre « ${c.titre} » ? Cette action est définitive.`)) return;
        await essayer(() => D.supprimer("chapitres", id));
        S.chapitres = S.chapitres.filter(x => x.id !== id);
        vueMatiere(mid);
      }
    };
    app.querySelector("tbody").onchange = async ev => {
      const el = ev.target, act = el.dataset.act; if (!act) return;
      const id = el.closest("tr").dataset.id;
      if (act === "date" && el.value) remplacer("chapitres", await essayer(() => D.modifier("chapitres", id, { termine_le: el.value })));
      if (act === "semaines" && Number(el.value) > 0) remplacer("chapitres", await essayer(() => D.modifier("chapitres", id, { semaines: Number(el.value) })));
      toast("Enregistré.");
      vueMatiere(mid);
    };
    document.getElementById("f-ajout").onsubmit = async ev => {
      ev.preventDefault();
      const f = ev.target, ordre = Math.max(-1, ...chapitresDe(mid).map(x => x.ordre)) + 1;
      remplacer("chapitres", await essayer(() => D.ajouter("chapitres", { matiere_id: mid, titre: f.titre.value.trim(), detail: f.detail.value.trim(), ordre })));
      vueMatiere(mid);
    };
  }

  // ------------------------------------------------------------------ bilans trimestriels
  function vueBilan(cid) {
    const classes = [...S.classes].sort(D.trierPar("ordre"));
    const cl = classe(cid) || classes[0];
    if (!cl) { app.innerHTML = `<section class="carte"><p>Aucune classe.</p></section>`; return; }
    const tri = C.trimestres || [];
    let h = `<div class="titre-page sans-impression"><h1>Bilans trimestriels</h1>
      <p class="gris">D’après les dates où les chapitres ont été terminés : aucun trimestre n’est imposé aux professeurs.</p>
      <div class="choix">${classes.map(c => `<a class="onglet ${c.id === cl.id ? "actif" : ""}" href="#/bilan/${encodeURIComponent(c.id)}">${esc(c.libelle)}</a>`).join("")}
      <button class="principal" onclick="window.print()">Imprimer ou enregistrer en PDF</button></div></div>
      <section class="carte impression"><div class="impression-tete"><img src="assets/logo.png" alt=""><div>
      <h2>Avancement des programmes · ${esc(cl.libelle)}</h2><p class="gris">Situation au ${esc(dateLongue(new Date()))}</p></div></div>
      <table class="tableau bilan"><thead><tr><th>Matière</th>`;
    tri.forEach(t => { h += `<th>${esc(t.nom)}<div class="gris petit">jusqu’au ${esc(dateCourte(t.fin))}</div></th>`; });
    h += `<th class="nb">Part du programme</th></tr></thead><tbody>`;
    for (const m of matieresDe(cl.id)) {
      const ch = chapitresDe(m.id);
      h += `<tr><td><b>${esc(m.nom)}</b></td>`;
      let debut = null;
      tri.forEach(t => {
        const fin = K.date(t.fin);
        const faits = ch.filter(c => c.etat === "termine" && c.termine_le && K.date(c.termine_le) <= fin && (!debut || K.date(c.termine_le) > debut));
        const avenir = debut && debut >= K.aujourdhui();
        const encours = !avenir && fin >= K.aujourdhui();
        h += `<td>${avenir ? `<span class="gris">à venir</span>` : faits.length
                ? `<ul>${faits.map(c => `<li>${esc(c.titre)}</li>`).join("")}</ul>` : `<span class="gris">—</span>`}
              ${avenir ? "" : `<div class="cumul">${K.fait(ch, encours ? K.aujourdhui() : fin)} % du programme
                ${encours ? "à ce jour (trimestre en cours)" : "à la fin du trimestre"}</div>`}</td>`;
        debut = fin;
      });
      const enc = ch.filter(c => c.etat === "en_cours");
      h += `<td class="nb"><b>${K.fait(ch)} %</b>${enc.length ? `<div class="gris petit">en cours : ${enc.map(c => esc(c.titre)).join(", ")}</div>` : ""}</td></tr>`;
    }
    h += `</tbody></table></section>`;
    app.innerHTML = h;
  }

  // ------------------------------------------------------------------ réglages
  function vueReglages() {
    const classes = [...S.classes].sort(D.trierPar("ordre"));
    let h = `<div class="titre-page"><h1>Réglages</h1></div>
      <section class="carte"><h2>Classes</h2><p class="gris aide">La date de fin du programme sert à calculer où il faudrait en être.
      Laissez quelques semaines de révisions avant les épreuves.</p>
      <div class="defile"><table class="tableau"><thead><tr><th>Code</th><th>Nom affiché</th><th>Rentrée</th><th>Fin du programme</th></tr></thead><tbody>`;
    for (const c of classes) {
      h += `<tr data-classe="${esc(c.id)}"><td>${esc(c.id)}</td><td><input data-champ="libelle" value="${esc(c.libelle)}"></td>
        <td><input type="date" data-champ="rentree" value="${esc(c.rentree)}"></td>
        <td><input type="date" data-champ="fin_programme" value="${esc(c.fin_programme)}"></td></tr>`;
    }
    h += `</tbody></table></div></section>
      <section class="carte"><h2>Matières</h2><p class="gris aide">Le nom du professeur est facultatif : la colonne n’apparaît dans le tableau de bord que si au moins un nom est rempli.</p>`;
    for (const c of classes) {
      h += `<h3>${esc(c.libelle)}</h3><div class="defile"><table class="tableau"><thead><tr><th>Matière</th><th>Professeur</th><th class="nb">Chapitres</th><th></th></tr></thead><tbody>`;
      for (const m of matieresDe(c.id)) {
        h += `<tr data-matiere="${esc(m.id)}"><td><input data-champ="nom" value="${esc(m.nom)}"></td>
          <td><input data-champ="professeur" value="${esc(m.professeur)}" placeholder="facultatif"></td>
          <td class="nb">${chapitresDe(m.id).length}</td>
          <td><button class="icone discret" data-act="suppr-matiere" title="Supprimer la matière" aria-label="Supprimer la matière">✕</button></td></tr>`;
      }
      h += `</tbody></table></div><form class="ajout" data-ajout="${esc(c.id)}"><input name="nom" placeholder="Ajouter une matière…" required><button>Ajouter</button></form>`;
    }
    h += `</section><section class="carte"><h2>Vacances</h2><p class="gris aide">Les jours de vacances ne comptent pas dans le rythme attendu.</p><ul>`;
    for (const v of [...S.vacances].sort((a, b) => a.debut.localeCompare(b.debut))) h += `<li>${esc(v.nom)} : du ${esc(dateCourte(v.debut))} au ${esc(dateCourte(v.fin))}</li>`;
    h += `</ul></section>`;
    app.innerHTML = h;

    app.onchange = async ev => {
      const el = ev.target, champ = el.dataset.champ; if (!champ) return;
      const trc = el.closest("[data-classe]"), trm = el.closest("[data-matiere]");
      if (trc) remplacer("classes", await essayer(() => D.modifier("classes", trc.dataset.classe, { [champ]: el.value })));
      if (trm) remplacer("matieres", await essayer(() => D.modifier("matieres", trm.dataset.matiere, { [champ]: el.value.trim() })));
      toast("Enregistré.");
    };
    app.onclick = async ev => {
      const b = ev.target.closest("[data-act='suppr-matiere']"); if (!b) return;
      const id = b.closest("[data-matiere]").dataset.matiere, m = matiere(id);
      if (!confirm(`Supprimer « ${m.nom} » et ses ${chapitresDe(id).length} chapitres ? Cette action est définitive.`)) return;
      await essayer(() => D.supprimer("matieres", id));
      S.matieres = S.matieres.filter(x => x.id !== id);
      S.chapitres = S.chapitres.filter(x => x.matiere_id !== id);
      vueReglages();
    };
    app.querySelectorAll("form[data-ajout]").forEach(f => {
      f.onsubmit = async ev => {
        ev.preventDefault();
        const cid = f.dataset.ajout, ordre = Math.max(-1, ...matieresDe(cid).map(x => x.ordre)) + 1;
        remplacer("matieres", await essayer(() => D.ajouter("matieres", { classe_id: cid, nom: f.nom.value.trim(), ordre })));
        vueReglages();
      };
    });
  }

  // ------------------------------------------------------------------ navigation
  function router() {
    if (!S) return;
    app.onchange = null; app.onclick = null;
    const h = decodeURIComponent(location.hash.replace(/^#\/?/, "")).split("/");
    document.querySelectorAll("#menu a").forEach(a => a.classList.toggle("actif",
      a.dataset.vue === (h[0] === "matiere" || !h[0] ? "accueil" : h[0])));
    if (h[0] === "matiere") vueMatiere(h[1]);
    else if (h[0] === "bilan") vueBilan(h[1]);
    else if (h[0] === "reglages") vueReglages();
    else vueAccueil();
    window.scrollTo(0, 0);
  }

  async function demarrer() {
    const session = await D.session();
    if (!session) { vueConnexion(false); return; }
    moi = session.user && session.user.email || "";
    document.getElementById("menu").hidden = false;
    const compte = document.getElementById("compte");
    compte.hidden = false;
    compte.innerHTML = `${D.demo ? `<span class="demo">Démonstration</span>` : ""}<span class="gris">${esc(moi)}</span>
      <button class="lien" id="deco">${D.demo ? "Réinitialiser" : "Se déconnecter"}</button>`;
    document.getElementById("deco").onclick = async () => { await D.deconnexion(); S = null; vueConnexion(false); };
    app.innerHTML = `<p class="chargement">Chargement…</p>`;
    try { S = await D.charger(); }
    catch (e) { app.innerHTML = `<section class="carte"><p>Impossible de charger les données : ${esc(e.message)}</p></section>`; return; }
    router();
  }

  let recuperation = /type=recovery/.test(location.hash);
  D.onAuth(evt => { if (evt === "PASSWORD_RECOVERY") { recuperation = true; vueConnexion(true); } });
  window.addEventListener("hashchange", router);
  if (recuperation) vueConnexion(true); else demarrer();
})();
