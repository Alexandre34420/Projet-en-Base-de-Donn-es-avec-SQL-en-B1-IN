-- Script de l'interrogation de la base de données
-- Scénario : Ingénierie Responsable analyse les performances de l'équipe

-- Requête 1 : Liste des projets actifs triés par nom
-- Données recherchées : Tous les projets en cours
-- Pourquoi : Obtenir une vue d'ensemble des projets sur lesquels travaille l'équipe actuellement
SELECT nom_projet, proprietaire_projet, url_depot_code
FROM PROJET
WHERE statut_projet = 'actif'
ORDER BY nom_projet;

-- Requête 2 : Stories de haute priorité (P1 et P2) triées par estimation décroissante
-- Données recherchées : Stories critiques avec leur effort estimé
-- Pourquoi : Identifier les tâches prioritaires nécessitant le plus de ressources
SELECT titre_story, priorite, estimation_points, criteres_acceptation
FROM STORY
WHERE priorite IN ('P1', 'P2')
ORDER BY estimation_points DESC, priorite;

-- Requête 3 : Liste unique des environnements de déploiement utilisés
-- Données recherchées : Environnements distincts (dev, test, stage, prod)
-- Pourquoi : Vérifier que tous les environnements nécessaires sont configurés
SELECT DISTINCT environnement
FROM DEPLOIEMENT
ORDER BY 
    CASE environnement
        WHEN 'dev' THEN 1
        WHEN 'test' THEN 2
        WHEN 'stage' THEN 3
        WHEN 'prod' THEN 4
    END;

-- Requête 4 : Incidents critiques (SEV1 et SEV2) encore ouverts
-- Données recherchées : Incidents graves non résolus
-- Pourquoi : Identifier les problèmes urgents nécessitant une attention immédiate
SELECT id_incident, severite, date_debut_incident, resume_post_mortem
FROM INCIDENT
WHERE severite IN ('SEV1', 'SEV2')
  AND date_fin_incident IS NULL
ORDER BY severite, date_debut_incident;

-- Requête 5 : Pull requests en attente de merge, triées par le plus ancien
-- Données recherchées : PRs ouvertes depuis le plus longtemps
-- Pourquoi : Identifier les blocages potentiels dans le processus de revue de code
SELECT id_pr, id_issue, commit_sha
FROM PULL_REQUEST
WHERE statut_pr = 'ouverte'
ORDER BY id_pr;

-- Requête 6 : Services utilisant Python (données uniques)
-- Données recherchées : Services développés en Python
-- Pourquoi : Identifier l'adoption de Python dans l'organisation pour planifier formations/ressources
SELECT DISTINCT nom_service
FROM SERVICE
WHERE nom_service LIKE '%Python%'
ORDER BY nom_service;


-- FONCTIONS D'AFFILIATION avec GROUP BY
-- Requête 7 : Vélocité moyenne par sprint (total des points estimés)
-- Données recherchées : Points de story complétés par sprint
-- Pourquoi : Mesurer la capacité de livraison de l'équipe et planifier les futurs sprints
SELECT 
    SP.nom_sprint,
    SP.date_debut,
    SP.date_fin,
    COUNT(ST.id_story) AS nombre_stories,
    SUM(ST.estimation_points) AS total_points
FROM SPRINT SP
LEFT JOIN STORY ST ON SP.id_sprint = ST.id_sprint
GROUP BY SP.id_sprint, SP.nom_sprint, SP.date_debut, SP.date_fin
ORDER BY SP.date_debut;

-- Requête 8 : Statistiques des builds par projet
-- Données recherchées : Taux de réussite des builds et couverture de tests moyenne
-- Pourquoi : Évaluer la stabilité du code et la qualité des tests par projet
SELECT 
    P.nom_projet,
    COUNT(B.id_build) AS total_builds,
    SUM(CASE WHEN B.statut_build = 'succès' THEN 1 ELSE 0 END) AS builds_reussis,
    ROUND(AVG(B.couverture_tests), 2) AS couverture_moyenne,
    ROUND(100.0 * SUM(CASE WHEN B.statut_build = 'succès' THEN 1 ELSE 0 END) / COUNT(B.id_build), 2) AS taux_reussite
FROM PROJET P
JOIN DEPLOIEMENT D ON P.id_projet = D.id_projet
JOIN BUILD B ON D.id_build = B.id_build
GROUP BY P.id_projet, P.nom_projet
ORDER BY taux_reussite DESC;

-- Requête 9 : Nombre d'incidents par projet et par sévérité
-- Données recherchées : Distribution des incidents par gravité
-- Pourquoi : Identifier les projets les plus problématiques et prioriser les efforts d'amélioration
SELECT 
    P.nom_projet,
    I.severite,
    COUNT(I.id_incident) AS nombre_incidents
FROM PROJET P
JOIN DEPLOIEMENT D ON P.id_projet = D.id_projet
JOIN INCIDENT I ON D.id_deploiement = I.id_deploiement
GROUP BY P.nom_projet, I.severite
ORDER BY P.nom_projet, I.severite;

-- Requête 10 : Répartition des types d'issues par projet
-- Données recherchées : Proportion de bugs, features et chores
-- Pourquoi : Évaluer si l'équipe passe trop de temps sur la correction de bugs et développement de features
SELECT 
    P.nom_projet,
    ISS.type_issue,
    COUNT(ISS.id_issue) AS nombre_issues,
    ROUND(100.0 * COUNT(ISS.id_issue) / SUM(COUNT(ISS.id_issue)) OVER GROUP BY P.nom_projet, 2 AS %
FROM PROJET P
JOIN EPIC E ON P.id_projet = E.id_projet
JOIN STORY ST ON E.id_epic = ST.id_epic
JOIN ISSUE ISS ON ST.id_story = ISS.id_story
GROUP BY P.nom_projet, ISS.type_issue
ORDER BY P.nom_projet, ISS.type_issue;

-- Requête 11 : Statut des actions d'amélioration par incident
-- Données recherchées : Taux de fermeture des actions d'amélioration
-- Pourquoi : S'assurer que l'équipe apprend de ses erreurs et met en œuvre les correctifs
SELECT 
    A.statut_action,
    COUNT(A.id_action) AS nombre_actions,
    ROUND(100.0 * COUNT(A.id_action) / SUM(COUNT(A.id_action)) OVER(), 2) AS nombre
FROM ACTION_AMELIORATION A
GROUP BY A.statut_action
ORDER BY nombre_actions DESC;

-- Requête 12 : Nombre de déploiements par environnement et statut
-- Données recherchées : Fréquence et taux de succès des déploiements
-- Pourquoi : Mesurer la capacité de livraison continue et identifier les environnements problématiques
SELECT 
    D.environnement,
    D.statut_deploiement,
    COUNT(D.id_deploiement) AS nombre_deploiements
FROM DEPLOIEMENT D
GROUP BY D.environnement, D.statut_deploiement
ORDER BY 
    CASE D.environnement
        WHEN 'dev' THEN 1
        WHEN 'test' THEN 2
        WHEN 'stage' THEN 3
        WHEN 'prod' THEN 4
    END,
    D.statut_deploiement;

-- ============================================
-- JOINTURES SIMPLES OU MULTIPLES
-- ============================================

-- Requête 13 : Stories avec leurs epics et sprints
-- Données recherchées : Vue complète des stories avec leur contexte
-- Pourquoi : Comprendre l'organisation du travail et la planification
SELECT 
    P.nom_projet,
    E.titre_epic,
    SP.nom_sprint,
    ST.titre_story,
    ST.priorite,
    ST.estimation_points
FROM PROJET P
JOIN EPIC E ON P.id_projet = E.id_projet
JOIN STORY ST ON E.id_epic = ST.id_epic
LEFT JOIN SPRINT SP ON ST.id_sprint = SP.id_sprint
ORDER BY P.nom_projet, E.titre_epic, ST.priorite;

-- Requête 14 : Traçabilité complète : Story → Issue → PR → Build → Déploiement
-- Données recherchées : Parcours complet d'une fonctionnalité du code au déploiement
-- Pourquoi : Analyser le pipeline de développement et identifier les difficultés
SELECT 
    ST.titre_story,
    ISS.type_issue,
    PR.statut_pr,
    B.statut_build,
    B.couverture_tests,
    D.environnement,
    D.statut_deploiement
FROM STORY ST
JOIN ISSUE ISS ON ST.id_story = ISS.id_story
JOIN PULL_REQUEST PR ON ISS.id_issue = PR.id_issue
JOIN BUILD B ON PR.id_pr = B.id_pr
JOIN DEPLOIEMENT D ON B.id_build = D.id_build
WHERE D.environnement = 'prod'
ORDER BY ST.titre_story;

-- Requête 15 : Incidents avec les actions d'amélioration générées
-- Données recherchées : Incidents et leurs plans de remédiation
-- Pourquoi : Vérifier que chaque incident a bien généré des actions correctives
SELECT 
    P.nom_projet,
    I.severite,
    I.date_debut_incident,
    I.resume_post_mortem,
    A.description_action,
    A.statut_action
FROM PROJET P
JOIN DEPLOIEMENT D ON P.id_projet = D.id_projet
JOIN INCIDENT I ON D.id_deploiement = I.id_deploiement
JOIN ACTION_AMELIORATION A ON I.id_incident = A.id_incident
ORDER BY I.severite, I.date_debut_incident;

-- Requête 16 : Services concernés par les ADR (décisions d'architecture)
-- Données recherchées : Services impactés par les décisions d'architecture
-- Pourquoi : Identifier les services en cours de refonte ou nécessitant le plus d'attention
SELECT 
    P.nom_projet,
    S.nom_service,
    COUNT(A.id_adr) AS nombre_adr,
    STRING_AGG(A.statut_adr, ', ') AS statuts_adr
FROM PROJET P
JOIN SERVICE S ON P.id_projet = S.id_projet
JOIN CONCERNER C ON S.id_service = C.id_service
JOIN ADR A ON C.id_adr = A.id_adr
GROUP BY P.nom_projet, S.nom_service
ORDER BY nombre_adr DESC;

-- Requête 17 : Lead time (indicateurs DORA) par projet
-- Données recherchées : Temps moyen de livraison par projet
-- Pourquoi : Mesurer l'efficacité du processus de développement (métrique DORA clé)
SELECT 
    P.nom_projet,
    ROUND(AVG(ID.lead_time), 2) AS lead_time_moyen,
    MIN(ID.lead_time) AS lead_time_min,
    MAX(ID.lead_time) AS lead_time_max
FROM PROJET P
JOIN INDICATEUR_DORA ID ON P.id_projet = ID.id_projet
GROUP BY P.nom_projet
ORDER BY lead_time_moyen;
