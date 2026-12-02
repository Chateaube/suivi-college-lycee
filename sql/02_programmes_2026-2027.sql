-- Programmes 2026-2027 (à lancer une seule fois, après 01_schema.sql)
insert into public.vacances (debut, fin, nom) values
 ('2026-10-17','2026-11-01','Toussaint'),('2026-12-19','2027-01-03','Noël'),
 ('2027-02-13','2027-02-28','Hiver'),('2027-04-10','2027-04-25','Printemps')
on conflict do nothing;
do $$
declare m uuid;
begin
insert into public.classes (id, libelle, ordre, fin_programme) values ('3E', '3e', 1, '2027-06-04') on conflict (id) do nothing;
if not exists (select 1 from public.matieres where classe_id = '3E') then
  insert into public.matieres (classe_id, nom, ordre) values ('3E', 'Français', 0) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Lecture — Se raconter, se représenter', 'Autobiographie et récit d’enfance : pacte autobiographique, narrateur et personnage ; Lecture d’une œuvre intégrale (récit autobiographique) et d’extraits ; autoportraits en peinture', 0),
    (m, 'Lecture — Dénoncer les travers de la société', 'Satire, fable, conte philosophique, caricature, théâtre comique ; Procédés de la critique : ironie, exagération, argumentation implicite', 1),
    (m, 'Lecture — Visions poétiques du monde', 'Poésie du XIXe au XXIe siècle : images, rythmes, lyrisme et engagement ; Lecture et mise en voix de poèmes ; anthologie personnelle', 2),
    (m, 'Lecture — Agir dans la cité : individu et pouvoir', 'Récits de guerre, témoignages, poésie de la Résistance, littérature engagée ; Lien avec le programme d’histoire (guerres totales, Résistance)', 3),
    (m, 'Lecture — Progrès et rêves scientifiques', 'Science-fiction, anticipation et dystopie : espoirs et craintes face au progrès', 4),
    (m, 'Langue — La phrase et ses constituants', 'Classes et fonctions grammaticales ; juxtaposition, coordination, subordination', 5),
    (m, 'Langue — Les propositions subordonnées', 'Relatives, conjonctives complétives, circonstancielles (cause, conséquence, but, concession…)', 6),
    (m, 'Langue — Le verbe : temps et modes', 'Indicatif, subjonctif, conditionnel ; concordance des temps ; discours rapporté', 7),
    (m, 'Langue — Accords et voix', 'Accord du participe passé ; voix active et passive ; accords dans le groupe nominal', 8),
    (m, 'Langue — Lexique et dictée', 'Formation des mots, étymologie, champs lexicaux ; entraînement à la dictée du brevet', 9),
    (m, 'Écrit et oral — Écrire un récit de soi', 'Récit autobiographique ou autoportrait ; réécriture et amélioration du brouillon', 10),
    (m, 'Écrit et oral — Argumenter', 'Thèse, arguments, exemples, connecteurs ; débat oral réglé', 11),
    (m, 'Écrit et oral — Sujets de réflexion et d’imagination', 'Plan, paragraphes argumentés, cohérence du récit ; lecture expressive', 12);
  insert into public.matieres (classe_id, nom, ordre) values ('3E', 'Mathématiques', 1) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Arithmétique', 'Nombres premiers, décomposition en produit de facteurs premiers, fractions irréductibles', 0),
    (m, 'Puissances et calcul numérique', 'Puissances de 10, notation scientifique, ordres de grandeur, racines carrées', 1),
    (m, 'Calcul littéral', 'Double distributivité, identités remarquables, factorisation de a² − b²', 2),
    (m, 'Équations', 'Équations du premier degré, équation produit nul, équation x² = a', 3),
    (m, 'Algorithmique et programmation', 'Scratch : variables, boucles, conditions, blocs personnalisés ; tableur', 4),
    (m, 'Théorème de Thalès', 'Configuration de Thalès, réciproque ; triangles semblables', 5),
    (m, 'Trigonométrie', 'Cosinus, sinus, tangente', 6),
    (m, 'Notion de fonction', 'Image, antécédent, tableau de valeurs, représentation graphique', 7),
    (m, 'Fonctions linéaires et affines', 'Proportionnalité, pourcentages, représentation graphique, lecture de coefficients', 8),
    (m, 'Transformations', 'Translations, rotations, symétries, homothéties ; frises et pavages', 9),
    (m, 'Statistiques et probabilités', 'Moyenne, médiane, étendue ; probabilités d’expériences à une ou deux épreuves', 10),
    (m, 'Grandeurs composées', 'Vitesse, débit, conversions', 11),
    (m, 'Espace et volumes', 'Sphère et boule, sections de solides, repérage sur la sphère (latitude, longitude) ; Agrandissement et réduction : effet sur les aires et les volumes', 12);
  insert into public.matieres (classe_id, nom, ordre) values ('3E', 'Histoire-géographie-EMC', 2) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Histoire — Civils et militaires dans la Première Guerre mondiale', 'L’Europe, un théâtre majeur des guerres totales (1914-1945)', 0),
    (m, 'Histoire — Démocraties fragilisées et expériences totalitaires dans l’Europe de l’entre-deux-guerres', 'L’Europe, un théâtre majeur des guerres totales (1914-1945)', 1),
    (m, 'Histoire — La Deuxième Guerre mondiale, une guerre d’anéantissement', 'L’Europe, un théâtre majeur des guerres totales (suite)', 2),
    (m, 'Histoire — La France défaite et occupée : régime de Vichy, collaboration, Résistance', 'L’Europe, un théâtre majeur des guerres totales (suite)', 3),
    (m, 'Histoire — Indépendances et construction de nouveaux États', 'Le monde depuis 1945', 4),
    (m, 'Histoire — Un monde bipolaire au temps de la guerre froide', 'Le monde depuis 1945', 5),
    (m, 'Histoire — Affirmation et mise en œuvre du projet européen', 'Le monde depuis 1945 (suite)', 6),
    (m, 'Histoire — Enjeux et conflits dans le monde après 1989', 'Le monde depuis 1945 (suite)', 7),
    (m, 'Histoire — 1944-1947 : refonder la République, redéfinir la démocratie', 'Françaises et Français dans une République repensée', 8),
    (m, 'Histoire — La Ve République, de la République gaullienne à l’alternance et à la cohabitation', 'Françaises et Français dans une République repensée (suite)', 9),
    (m, 'Histoire — Femmes et hommes dans la société des années 1950 aux années 1980', 'Françaises et Français dans une République repensée (suite)', 10),
    (m, 'Géographie — Les aires urbaines, une nouvelle géographie d’une France mondialisée', 'Dynamiques territoriales de la France contemporaine', 11),
    (m, 'Géographie — Les espaces productifs et leurs évolutions', 'Dynamiques territoriales (suite)', 12),
    (m, 'Géographie — Les espaces de faible densité et leurs atouts', 'Dynamiques territoriales (suite)', 13),
    (m, 'Géographie — Aménager pour répondre aux inégalités croissantes entre territoires français, à toutes les échelles', 'Pourquoi et comment aménager le territoire ?', 14),
    (m, 'Géographie — Les territoires ultramarins français : une problématique spécifique', 'Pourquoi et comment aménager le territoire ?', 15),
    (m, 'Géographie — L’Union européenne, un nouveau territoire de référence et d’appartenance', 'Le rôle de la France dans l’Union européenne', 16),
    (m, 'Géographie — La France et l’Europe dans le monde', 'Le rôle de la France dans l’Union européenne', 17),
    (m, 'EMC — Les règles du jeu démocratique', 'La Constitution, norme juridique fondamentale, et ses évolutions depuis 1958', 18),
    (m, 'EMC — Les règles du jeu démocratique (suite)', 'Les institutions européennes et la citoyenneté européenne', 19),
    (m, 'EMC — Les acteurs du jeu démocratique : l’opinion', 'Médias, sondages, désinformation et théories du complot, protection des lanceurs d’alerte', 20),
    (m, 'EMC — Les acteurs du jeu démocratique : l’engagement collectif', 'Élections et référendums ; engagement politique, syndical, associatif ; droit de manifester', 21);
  insert into public.matieres (classe_id, nom, ordre) values ('3E', 'Physique-chimie', 3) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Organisation de la matière', 'Atomes, noyau et électrons ; ions ; tests d’identification des ions', 0),
    (m, 'Transformations chimiques', 'Solutions acides et basiques, pH ; réaction entre un acide et un métal ; équation de réaction, conservation de la masse', 1),
    (m, 'Mouvement et interactions', 'Forces et leurs caractéristiques ; poids et masse ; gravitation', 2),
    (m, 'L’énergie et ses conversions', 'Énergie cinétique et potentielle ; loi d’Ohm ; puissance P = U × I ; énergie E = P × t', 3),
    (m, 'Des signaux pour observer et communiquer', 'Lumière : propagation, vitesse, année-lumière ; son : fréquence, vitesse', 4);
  insert into public.matieres (classe_id, nom, ordre) values ('3E', 'SVT', 4) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Génétique', 'ADN, gènes, allèles, chromosomes ; mitose, méiose et fécondation ; diversité génétique', 0),
    (m, 'Évolution des êtres vivants', 'Parenté entre espèces, sélection naturelle, biodiversité', 1),
    (m, 'Immunité et santé', 'Micro-organismes, réactions immunitaires, vaccination, antibiotiques et résistances', 2),
    (m, 'La planète Terre et l’action humaine', 'Risques naturels, exploitation des ressources, changement climatique et ses impacts', 3);
  insert into public.matieres (classe_id, nom, ordre) values ('3E', 'Technologie', 5) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Design, innovation et créativité', 'Démarche de projet : cahier des charges, croquis, prototype', 0),
    (m, 'Objets techniques, services et changements induits', 'Fonctions, contraintes, évolution des objets ; impact environnemental et cycle de vie', 1),
    (m, 'Modélisation et simulation', 'Chaînes d’énergie et d’information, modélisation numérique (CAO)', 2),
    (m, 'Informatique et programmation', 'Objets connectés, réseaux, capteurs et actionneurs, algorithmes', 3);
  insert into public.matieres (classe_id, nom, ordre) values ('3E', 'Oral du brevet', 6) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Choix du sujet', 'Présentation des attendus et choix individuel ou en groupe', 0),
    (m, 'Préparation', 'Recherches, plan, diaporama ou dossier', 1),
    (m, 'Oral blanc', 'Exposé puis entretien, avec grille d’évaluation', 2),
    (m, 'Soutenance', 'Date fixée par l’établissement (avant les écrits)', 3);
end if;
insert into public.classes (id, libelle, ordre, fin_programme) values ('1STMG', '1re STMG', 2, '2027-05-28') on conflict (id) do nothing;
if not exists (select 1 from public.matieres where classe_id = '1STMG') then
  insert into public.matieres (classe_id, nom, ordre) values ('1STMG', 'Français', 0) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Œuvres — La poésie du XIXe au XXIe siècle', 'Arthur Rimbaud, Cahier de Douai (parcours : émancipations créatrices) ; Francis Ponge, La rage de l’expression (parcours : dans l’atelier du poète) · de « Berges de la Loire » à « Le mimosa » ; Hélène Dorion, Mes forêts (parcours : la poésie, la nature, l’intime)', 0),
    (m, 'Œuvres — La littérature d’idées du XVIe au XVIIIe siècle', 'Étienne de La Boétie, Discours de la servitude volontaire (parcours : « défendre » et « entretenir » la liberté) ; Fontenelle, Entretiens sur la pluralité des mondes (parcours : le goût de la science) · premier, second et troisième soirs ; Françoise de Graffigny, Lettres d’une Péruvienne', 1),
    (m, 'Œuvres — Le roman et le récit du Moyen Âge au XXIe siècle', 'Chrétien de Troyes, Le Chevalier de la charrette (parcours : héroïsme et amour) ; Émile Zola, Thérèse Raquin (parcours : anatomie des passions) ; Simone Schwarz-Bart, Pluie et vent sur Télumée Miracle', 2),
    (m, 'Œuvres — Le théâtre du XVIIe au XXIe siècle', 'Pierre Corneille, Le Menteur ; Alfred de Musset, On ne badine pas avec l’amour ; Nathalie Sarraute, Pour un oui ou pour un non', 3),
    (m, 'Œuvres — Bilan des lectures', 'Textes étudiés en explication linéaire, lectures cursives, œuvre choisie pour l’entretien', 4),
    (m, 'Méthodes — Le commentaire', 'Lire et problématiser un texte ; construire un plan ; rédiger', 5),
    (m, 'Méthodes — La contraction de texte', 'Réduire un texte au quart en respectant son énonciation', 6),
    (m, 'Méthodes — L’explication linéaire', 'Explication d’un texte étudié et question de grammaire', 7),
    (m, 'Méthodes — L’essai', 'Répondre à une question liée au texte par un développement argumenté', 8),
    (m, 'Méthodes — L’entretien', 'Présenter l’œuvre choisie et dialoguer avec l’examinateur', 9),
    (m, 'Langue — Les relations au sein de la phrase complexe', 'Juxtaposition, coordination, subordination', 10),
    (m, 'Langue — Les subordonnées', 'Relatives, complétives, circonstancielles', 11),
    (m, 'Langue — L’interrogation', 'Interrogation directe et indirecte, totale et partielle', 12),
    (m, 'Langue — La négation', 'Négation totale et partielle, restriction', 13);
  insert into public.matieres (classe_id, nom, ordre) values ('1STMG', 'Mathématiques', 1) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Suites numériques', 'Suites arithmétiques et géométriques, modélisation d’évolutions discrètes ; Situations algorithmiques', 0),
    (m, 'Fonctions de la variable réelle', 'Fonctions comme modèles d’évolutions continues ; fonctions polynômes de degré 2 et de degré 3', 1),
    (m, 'Algorithmique et programmation', 'Variables, fonctions, listes, sélection de données (Python)', 2),
    (m, 'Dérivation', 'Point de vue local (nombre dérivé, tangente) et global (fonction dérivée, variations)', 3),
    (m, 'Séries statistiques à deux variables', 'Nuage de points, ajustement', 4),
    (m, 'Probabilités conditionnelles et indépendance', 'Tableaux croisés, arbres pondérés, distinguer P(A∩B), P_A(B) et P_B(A)', 5),
    (m, 'Épreuves indépendantes et variables aléatoires', 'Modèle associé à plusieurs épreuves indépendantes ; loi d’une variable aléatoire, espérance', 6);
end if;
insert into public.classes (id, libelle, ordre, fin_programme) values ('1G', '1re générale', 3, '2027-05-28') on conflict (id) do nothing;
if not exists (select 1 from public.matieres where classe_id = '1G') then
  insert into public.matieres (classe_id, nom, ordre) values ('1G', 'Français', 0) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Œuvres — La poésie du XIXe au XXIe siècle', 'Arthur Rimbaud, Cahier de Douai (parcours : émancipations créatrices) ; Francis Ponge, La rage de l’expression (parcours : dans l’atelier du poète) ; Hélène Dorion, Mes forêts (parcours : la poésie, la nature, l’intime)', 0),
    (m, 'Œuvres — La littérature d’idées du XVIe au XVIIIe siècle', 'Étienne de La Boétie, Discours de la servitude volontaire (parcours : « défendre » et « entretenir » la liberté) ; Fontenelle, Entretiens sur la pluralité des mondes (parcours : le goût de la science) ; Françoise de Graffigny, Lettres d’une Péruvienne', 1),
    (m, 'Œuvres — Le roman et le récit du Moyen Âge au XXIe siècle', 'Chrétien de Troyes, Le Chevalier de la charrette (parcours : le roman et l’invention de l’amour) ; Émile Zola, Pot-Bouille (parcours : dévoiler les rouages de la société) ; Simone Schwarz-Bart, Pluie et vent sur Télumée Miracle (parcours : tisser les mémoires, habiter le monde)', 2),
    (m, 'Œuvres — Le théâtre du XVIIe au XXIe siècle', 'Pierre Corneille, Le Menteur ; Alfred de Musset, On ne badine pas avec l’amour ; Nathalie Sarraute, Pour un oui ou pour un non', 3),
    (m, 'Œuvres — Bilan des lectures', 'Textes étudiés en explication linéaire, lectures cursives, œuvre choisie pour l’entretien', 4),
    (m, 'Méthodes — Le commentaire', 'Lire et problématiser un texte ; construire un plan ; rédiger', 5),
    (m, 'Méthodes — La dissertation', 'Sur une œuvre et son parcours : problématique, arguments, exemples précis', 6),
    (m, 'Méthodes — L’explication linéaire', 'Explication d’un texte étudié et question de grammaire', 7),
    (m, 'Méthodes — L’entretien', 'Présenter l’œuvre choisie et dialoguer avec l’examinateur', 8),
    (m, 'Langue — Les relations au sein de la phrase complexe', 'Juxtaposition, coordination, subordination', 9),
    (m, 'Langue — Les subordonnées', 'Relatives, complétives, circonstancielles', 10),
    (m, 'Langue — L’interrogation', 'Interrogation directe et indirecte, totale et partielle', 11),
    (m, 'Langue — La négation', 'Négation totale et partielle, restriction', 12);
  insert into public.matieres (classe_id, nom, ordre) values ('1G', 'Mathématiques', 1) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Suites numériques, modèles discrets', 'Suites arithmétiques et géométriques, sens de variation', 0),
    (m, 'Second degré', 'Équations, fonctions polynômes du second degré, signe', 1),
    (m, 'Dérivation', 'Nombre dérivé, tangente, fonctions dérivées', 2),
    (m, 'Variations et courbes représentatives', 'Sens de variation, extremums', 3),
    (m, 'Fonction exponentielle', 'Définition, propriétés, lien avec les suites géométriques', 4),
    (m, 'Trigonométrie', 'Cercle trigonométrique, radian, cosinus et sinus', 5),
    (m, 'Calcul vectoriel et produit scalaire', 'Produit scalaire, applications au calcul de longueurs et d’angles', 6),
    (m, 'Géométrie repérée', 'Équations de droites et de cercles', 7),
    (m, 'Probabilités conditionnelles et variables aléatoires', 'Indépendance, arbres pondérés, variables aléatoires réelles, espérance', 8),
    (m, 'Algorithmique : listes', 'Notion de liste en Python', 9);
end if;
insert into public.classes (id, libelle, ordre, fin_programme) values ('TSTMG', 'Terminale STMG (mercatique)', 4, '2027-05-28') on conflict (id) do nothing;
if not exists (select 1 from public.matieres where classe_id = 'TSTMG') then
  insert into public.matieres (classe_id, nom, ordre) values ('TSTMG', 'Philosophie', 0) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'La liberté', 'Notion', 0),
    (m, 'Introduction à la philosophie ; la dissertation', '', 1),
    (m, 'La justice', 'Notion', 2),
    (m, 'L’explication de texte', '', 3),
    (m, 'La vérité', 'Notion', 4),
    (m, 'La science', 'Notion', 5),
    (m, 'La technique', 'Notion', 6),
    (m, 'La nature', 'Notion', 7),
    (m, 'Repères et auteurs', '', 8),
    (m, 'La religion', 'Notion', 9);
  insert into public.matieres (classe_id, nom, ordre) values ('TSTMG', 'Droit et économie', 1) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Droit — Thème 5 : Quel est le rôle du contrat ?', 'La formation du contrat ; L’exécution du contrat', 0),
    (m, 'Droit — Thème 6 : Qu’est-ce qu’être responsable ?', 'Le dommage réparable ; Régimes de responsabilité : spéciaux, contractuelle, extra-contractuelle ; Les moyens d’exonération', 1),
    (m, 'Droit — Thème 7 : Comment le droit encadre-t-il le travail salarié ?', 'Le contrat de travail (CDI et autres formes) ; La rupture du contrat de travail ; Les libertés individuelles et collectives', 2),
    (m, 'Droit — Thème 8 : Dans quel cadre et comment entreprendre ?', 'Droit de la concurrence ; Entreprise individuelle et société commerciale ; Partenariats contractuels', 3),
    (m, 'Économie — Thème 6 : Comment l’État peut-il intervenir dans l’économie ?', 'L’intervention de l’État ; défaillances des marchés et de l’État', 4),
    (m, 'Économie — Thème 6 (suite)', 'Les politiques économiques de l’État et de l’Europe ; les politiques sociales', 5),
    (m, 'Économie — Thème 7 : Quelle est l’influence de l’État sur l’évolution de l’emploi et du chômage ?', 'Activité et chômage ; offre et demande de travail ; emploi public ; politiques de l’emploi', 6),
    (m, 'Économie — Thème 8 : Comment organiser le commerce international dans un contexte d’ouverture des échanges ?', 'Échanges inter- et intra-branches ; politiques commerciales ; règlement des différends entre États', 7),
    (m, 'Économie — Thème 9 : Comment concilier la croissance économique et le développement durable ?', 'Sources d’une croissance soutenable ; développement, réduction de la pauvreté, économie de l’éducation', 8);
  insert into public.matieres (classe_id, nom, ordre) values ('TSTMG', 'Management, gestion et mercatique', 2) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Thème 1 : Les organisations et l’activité de production', '1.1 Quels produits ou quels services pour quels besoins ? ; 1.2 Quelles ressources pour produire ?', 0),
    (m, 'Thème 1 (suite)', '1.3 Quels choix d’organisation de la production pour concilier flexibilité, qualité et maîtrise des coûts ? ; 1.4 Les transformations numériques, une chance pour la production ? ; 1.5 Comment assurer un fonctionnement cohérent des organisations ?', 1),
    (m, 'Thème 2 : Les organisations et les acteurs', '2.1 Comment fédérer les acteurs de l’organisation ? ; 2.2 Les transformations numériques, vecteur d’amélioration de la relation avec les clients et usagers ? ; 2.3 Communique-t-on de la même manière avec tous les acteurs ?', 2),
    (m, 'Thème 3 : Les organisations et la société', '3.1 Les organisations peuvent-elles s’affranchir des questions de société ? ; 3.2 Les changements de modes de vie s’imposent-ils aux organisations ? ; 3.3 Les transformations numériques, de nouvelles responsabilités pour les organisations ? ; 3.4 Quelles relations entre les organisations et leur écosystème ?', 3),
    (m, 'Mercatique — Thème 1 : La définition de l’offre', '1.1 La personnalisation de l’offre est-elle incontournable ? ; 1.2 Toute consommation crée-t-elle de l’expérience ?', 4),
    (m, 'Mercatique — Thème 1 (suite)', '1.3 Le prix, entre raison et illusion ?', 5),
    (m, 'Mercatique — Projet de gestion', 'Choix d’une organisation et d’une problématique mercatique', 6),
    (m, 'Mercatique — Thème 2 : La distribution de l’offre', '2.1 Distribution de l’offre : peut-on se passer d’intermédiaires ? ; 2.2 Le consommateur dicte-t-il les choix de distribution ? ; 2.3 Les technologies numériques, une autre manière de penser la distribution ?', 7),
    (m, 'Mercatique — Thème 3 : La communication de l’offre', '3.1 Communiquer : quelle visibilité et quels médias pour valoriser l’offre ? ; 3.2 Comment enrichir la relation client grâce au numérique ?', 8),
    (m, 'Mercatique — Projet de gestion et Grand oral', 'Lien entre le projet et les questions du Grand oral', 9);
  insert into public.matieres (classe_id, nom, ordre) values ('TSTMG', 'Grand oral', 3) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Présentation de l’épreuve', 'Exemples de questions, rôle du jury', 0),
    (m, 'Choix des questions', 'Recherches et problématisation', 1),
    (m, 'Construire l’exposé', 'Plan, support, gestion du temps (5 min sans notes)', 2),
    (m, 'Entraînements', 'Exposé, échange avec le jury, projet d’orientation', 3),
    (m, 'Grand oral', 'Dernières répétitions', 4);
end if;
insert into public.classes (id, libelle, ordre, fin_programme) values ('TG', 'Terminale générale', 5, '2027-05-28') on conflict (id) do nothing;
if not exists (select 1 from public.matieres where classe_id = 'TG') then
  insert into public.matieres (classe_id, nom, ordre) values ('TG', 'Philosophie', 0) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'La conscience', 'Notion', 0),
    (m, 'L’inconscient', 'Notion', 1),
    (m, 'Le langage', 'Notion', 2),
    (m, 'Introduction à la philosophie ; la dissertation', '', 3),
    (m, 'La liberté', 'Notion', 4),
    (m, 'Le devoir', 'Notion', 5),
    (m, 'La justice', 'Notion', 6),
    (m, 'L’État', 'Notion', 7),
    (m, 'L’explication de texte', '', 8),
    (m, 'La raison', 'Notion', 9),
    (m, 'La vérité', 'Notion', 10),
    (m, 'La science', 'Notion', 11),
    (m, 'La technique', 'Notion', 12),
    (m, 'L’art', 'Notion', 13),
    (m, 'Le travail', 'Notion', 14),
    (m, 'Le temps', 'Notion', 15),
    (m, 'Le bonheur', 'Notion', 16),
    (m, 'Repères et auteurs', '', 17),
    (m, 'La nature', 'Notion', 18),
    (m, 'La religion', 'Notion', 19);
  insert into public.matieres (classe_id, nom, ordre) values ('TG', 'Spé maths', 1) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Suites', 'Raisonnement par récurrence, limites de suites, suites monotones', 0),
    (m, 'Combinatoire et dénombrement', 'Listes, arrangements, permutations, combinaisons', 1),
    (m, 'Limites de fonctions et continuité', 'Limites, asymptotes, théorème des valeurs intermédiaires', 2),
    (m, 'Compléments sur la dérivation', 'Dérivée d’une composée, dérivée seconde, convexité', 3),
    (m, 'Fonction logarithme', 'Logarithme népérien, propriétés algébriques, étude de fonctions', 4),
    (m, 'Géométrie dans l’espace', 'Vecteurs, droites et plans ; orthogonalité et distances ; représentations paramétriques et équations cartésiennes', 5),
    (m, 'Primitives, équations différentielles, intégration', 'Primitives, équations y′ = ay + b, calcul intégral, aires', 6),
    (m, 'Fonctions sinus et cosinus', 'Étude des fonctions trigonométriques', 7),
    (m, 'Probabilités', 'Épreuves indépendantes, loi binomiale ; sommes de variables aléatoires ; concentration, loi des grands nombres', 8);
  insert into public.matieres (classe_id, nom, ordre) values ('TG', 'Spé physique-chimie', 2) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Composition d’un système', 'Acides et bases, pH ; dosages par titrage ; analyse spectroscopique', 0),
    (m, 'Décrire un mouvement', 'Vecteurs position, vitesse, accélération', 1),
    (m, 'Évolution temporelle d’un système', 'Cinétique chimique ; décroissance radioactive', 2),
    (m, 'Lois de Newton', 'Deuxième loi de Newton, mouvement dans un champ uniforme, mouvement des satellites et lois de Kepler', 3),
    (m, 'Prévoir l’état final d’un système', 'Équilibre chimique, quotient de réaction, force des acides et des bases ; piles et électrolyse', 4),
    (m, 'Écoulement d’un fluide', 'Poussée d’Archimède, écoulement d’un fluide', 5),
    (m, 'Ondes et signaux', 'Intensité sonore, diffraction, interférences, effet Doppler ; lunette astronomique ; effet photoélectrique', 6),
    (m, 'Dynamique d’un système électrique', 'Condensateur, circuit RC', 7),
    (m, 'Énergie : conversions et transferts', 'Premier principe de la thermodynamique, transferts thermiques, bilans d’énergie', 8),
    (m, 'Synthèse organique', 'Stratégies de synthèse', 9);
  insert into public.matieres (classe_id, nom, ordre) values ('TG', 'Spé SVT', 3) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Génétique et évolution', 'Origine du génotype des individus, brassages génétiques, mutations ; complexification des génomes', 0),
    (m, 'Génétique et évolution (suite)', 'Évolution et biodiversité ; l’évolution humaine', 1),
    (m, 'À la recherche du passé géologique de notre planète', 'Datation relative et absolue ; traces d’une ancienne chaîne de montagnes', 2),
    (m, 'De la plante sauvage à la plante domestiquée', 'Organisation et reproduction de la plante, domestication', 3),
    (m, 'Les climats de la Terre', 'Comprendre le passé pour agir aujourd’hui et demain', 4),
    (m, 'Comportements, mouvement et système nerveux', 'Réflexe myotatique, motricité volontaire, cerveau', 5),
    (m, 'Produire le mouvement et gérer le stress', 'Contraction musculaire et apport d’énergie ; comportements et stress', 6);
  insert into public.matieres (classe_id, nom, ordre) values ('TG', 'Grand oral', 4) returning id into m;
  insert into public.chapitres (matiere_id, titre, detail, ordre) values
    (m, 'Présentation de l’épreuve', 'Exemples de questions, rôle du jury', 0),
    (m, 'Choix des questions', 'Recherches et problématisation', 1),
    (m, 'Construire l’exposé', 'Plan, support, gestion du temps (5 min sans notes)', 2),
    (m, 'Entraînements', 'Exposé, échange avec le jury, projet d’orientation', 3),
    (m, 'Grand oral', 'Dernières répétitions', 4);
end if;
end $$;
