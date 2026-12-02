// Réglages du site. L'adresse du projet Supabase et sa clé « publishable » (ou « anon ») sont faites pour être
// publiques : les données ne sont lisibles qu'après connexion avec un compte créé par la direction.
window.CONFIG = {
  supabaseUrl: "",
  supabaseCle: "",
  // fins de trimestre (bilans trimestriels) : 1er trimestre = périodes 1 et 2, 2e = périodes 3 et 4
  trimestres: [
    { nom: "1er trimestre", fin: "2026-12-18" },
    { nom: "2e trimestre", fin: "2027-04-09" },
    { nom: "3e trimestre", fin: "2027-07-02" }
  ],
  // sans mise à jour depuis ce nombre de jours, la date s'affiche en rouge
  joursSansNouvelles: 21
};
