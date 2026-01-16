-- Script d'insertion des données
-- Système de gestion de projet développement

-- ============================================
-- 1. Insertion dans PROJET (3 lignes)
-- ============================================
INSERT INTO PROJET (id_projet, nom_projet, statut_projet, proprietaire_projet, url_depot_code) VALUES
('proj-001', 'Application E-commerce', 'actif', 'Équipe Alpha'),
('proj-002', 'API de paiement', 'actif', 'Équipe Beta'),
('proj-003', 'Dashboard Analytics', 'actif', 'Équipe Gamma');

-- ============================================
-- 2. Insertion dans SERVICE (6 lignes - 2 par projet)
-- ============================================
INSERT INTO SERVICE (id_service, id_projet, nom_service) VALUES
('srv-001', 'proj-001', 'Service Catalogue'),
('srv-002', 'proj-001', 'Service Paiement'),
('srv-003', 'proj-002', 'Service Transactions'),
('srv-004', 'proj-002', 'Service Python API Gateway'),
('srv-005', 'proj-003', 'Service ETL Python'),
('srv-006', 'proj-003', 'Service Visualisation');

-- ============================================
-- 3. Insertion dans ADR (6 lignes - 2 par projet)
-- ============================================
INSERT INTO ADR (id_adr, id_projet, version_adr, statut_adr) VALUES
('adr-001', 'proj-001', 1, 'acceptée'),
('adr-002', 'proj-001', 2, 'acceptée'),
('adr-003', 'proj-002', 1, 'acceptée'),
('adr-004', 'proj-002', 1, 'proposée'),
('adr-005', 'proj-003', 1, 'acceptée'),
('adr-006', 'proj-003', 2, 'acceptée');

-- ============================================
-- 4. Insertion dans INDICATEUR_DORA (6 lignes - 2 par projet)
-- ============================================
INSERT INTO INDICATEUR_DORA (id_dora, id_projet, lead_time) VALUES
('dora-001', 'proj-001', 48.50),
('dora-002', 'proj-001', 36.25),
('dora-003', 'proj-002', 24.75),
('dora-004', 'proj-002', 72.30),
('dora-005', 'proj-003', 28.90),
('dora-006', 'proj-003', 15.50);

-- ============================================
-- 5. Insertion dans EPIC (6 lignes - 2 par projet)
-- ============================================
INSERT INTO EPIC (id_epic, id_projet, titre_epic) VALUES
('epic-001', 'proj-001', 'Gestion du catalogue produits'),
('epic-002', 'proj-001', 'Système de paiement sécurisé'),
('epic-003', 'proj-002', 'Intégration des passerelles'),
('epic-004', 'proj-002', 'API Python pour transactions'),
('epic-005', 'proj-003', 'Pipeline ETL Python'),
('epic-006', 'proj-003', 'Dashboards interactifs');

-- ============================================
-- 6. Insertion dans SPRINT (9 lignes - 3 par projet)
-- ============================================
INSERT INTO SPRINT (id_sprint, id_projet, nom_sprint, date_debut, date_fin) VALUES
('sprint-001', 'proj-001', 'Sprint 1 - Setup', '2024-01-15', '2024-01-29'),
('sprint-002', 'proj-001', 'Sprint 2 - Core Features', '2024-01-30', '2024-02-13'),
('sprint-003', 'proj-001', 'Sprint 3 - Refinement', '2024-02-14', '2024-02-28'),
('sprint-004', 'proj-002', 'Sprint 1 - Foundation', '2024-01-10', '2024-01-24'),
('sprint-005', 'proj-002', 'Sprint 2 - Integration Python', '2024-01-25', '2024-02-08'),
('sprint-006', 'proj-002', 'Sprint 3 - Security', '2024-02-09', '2024-02-23'),
('sprint-007', 'proj-003', 'Sprint 1 - Architecture', '2024-01-05', '2024-01-19'),
('sprint-008', 'proj-003', 'Sprint 2 - Dashboard', '2024-01-20', '2024-02-03'),
('sprint-009', 'proj-003', 'Sprint 3 - Python Analytics', '2024-02-04', '2024-02-18');

-- ============================================
-- 7. Insertion dans STORY (18 lignes - 6 par projet)
-- ============================================
INSERT INTO STORY (id_story, id_epic, id_sprint, titre_story, criteres_acceptation, priorite, estimation_points) VALUES
('story-001', 'epic-001', 'sprint-001', 'Afficher liste des produits', 'Liste complète, pagination, filtres fonctionnels', 'P1', 8),
('story-002', 'epic-001', 'sprint-001', 'Ajouter produit au panier', 'Panier mis à jour, notification utilisateur', 'P1', 5),
('story-003', 'epic-002', 'sprint-002', 'Intégrer Stripe', 'Paiement fonctionnel, webhooks configurés', 'P1', 13),
('story-004', 'epic-002', 'sprint-002', 'Valider formulaire paiement', 'Validation côté client et serveur', 'P2', 3),
('story-005', 'epic-001', 'sprint-003', 'Optimiser recherche produits', 'Temps réponse < 500ms', 'P3', 5),
('story-006', 'epic-002', 'sprint-003', 'Ajouter logs de transaction', 'Toutes transactions tracées', 'P2', 3),
('story-007', 'epic-003', 'sprint-004', 'Créer endpoint POST payment', 'API RESTful, documentation OpenAPI', 'P1', 8),
('story-008', 'epic-004', 'sprint-004', 'Implémenter Python SDK', 'SDK python fonctionnel avec tests', 'P1', 13),
('story-009', 'epic-003', 'sprint-005', 'Gestion erreurs paiement', 'Retry automatique, notifications', 'P1', 8),
('story-010', 'epic-004', 'sprint-005', 'Dashboard transactions Python', 'Visualisation temps réel', 'P2', 5),
('story-011', 'epic-003', 'sprint-006', 'Ajouter authentification OAuth2', 'Tokens JWT, refresh tokens', 'P1', 13),
('story-012', 'epic-004', 'sprint-006', 'Chiffrement données sensibles', 'AES-256, clés rotatives', 'P1', 8),
('story-013', 'epic-005', 'sprint-007', 'Architecture Python backend', 'FastAPI, PostgreSQL, Redis', 'P1', 13),
('story-014', 'epic-005', 'sprint-007', 'Pipeline ETL Python données', 'Extraction, transformation, load automatiques', 'P1', 13),
('story-015', 'epic-006', 'sprint-008', 'Graphiques interactifs', 'Charts.js, réactivité temps réel', 'P2', 8),
('story-016', 'epic-006', 'sprint-008', 'Export rapport PDF', 'Génération automatique, template personnalisable', 'P3', 5),
('story-017', 'epic-005', 'sprint-009', 'Analyse prédictive Python', 'Modèle ML, prédictions fiables', 'P2', 21),
('story-018', 'epic-006', 'sprint-009', 'Alertes anomalies', 'Détection automatique, notifications', 'P2', 8);

-- ============================================
-- 8. Insertion dans ISSUE (24 lignes)
-- ============================================
INSERT INTO ISSUE (id_issue, id_story, type_issue) VALUES
('issue-001', 'story-001', 'feature'),
('issue-002', 'story-001', 'bug'),
('issue-003', 'story-002', 'feature'),
('issue-004', 'story-003', 'feature'),
('issue-005', 'story-003', 'bug'),
('issue-006', 'story-004', 'feature'),
('issue-007', 'story-005', 'chore'),
('issue-008', 'story-006', 'feature'),
('issue-009', 'story-007', 'feature'),
('issue-010', 'story-008', 'feature'),
('issue-011', 'story-008', 'bug'),
('issue-012', 'story-009', 'feature'),
('issue-013', 'story-010', 'feature'),
('issue-014', 'story-011', 'feature'),
('issue-015', 'story-012', 'feature'),
('issue-016', 'story-012', 'bug'),
('issue-017', 'story-013', 'feature'),
('issue-018', 'story-014', 'feature'),
('issue-019', 'story-015', 'feature'),
('issue-020', 'story-016', 'feature'),
('issue-021', 'story-017', 'feature'),
('issue-022', 'story-017', 'bug'),
('issue-023', 'story-018', 'feature'),
('issue-024', 'story-014', 'chore');

-- ============================================
-- 9. Insertion dans PULL_REQUEST (20 lignes)
-- ============================================
INSERT INTO PULL_REQUEST (id_pr, id_issue, statut_pr, date_fusion, commit_sha) VALUES
('pr-001', 'issue-001', 'mergée', '2024-01-18 14:30:00', 'a1b2c3d4e5f67890abcdef1234567890abcdef12'),
('pr-002', 'issue-002', 'mergée', '2024-01-19 10:15:00', 'b2c3d4e5f6a78901bcdef12345678901bcdef123'),
('pr-003', 'issue-003', 'mergée', '2024-01-20 16:45:00', 'c3d4e5f6a7b89012cdef123456789012cdef1234'),
('pr-004', 'issue-004', 'mergée', '2024-02-01 11:20:00', 'd4e5f6a7b8c90123def1234567890123def12345'),
('pr-005', 'issue-005', 'fermée', NULL, 'e5f6a7b8c9d01234ef12345678901234ef123456'),
('pr-006', 'issue-006', 'mergée', '2024-02-05 09:30:00', 'f6a7b8c9d0e12345f123456789012345f1234567'),
('pr-007', 'issue-007', 'mergée', '2024-02-20 13:00:00', 'a7b8c9d0e1f23456123456789012345612345678'),
('pr-008', 'issue-008', 'mergée', '2024-02-22 15:00:00', 'b8c9d0e1f2a34567234567890123456723456789'),
('pr-009', 'issue-009', 'mergée', '2024-01-22 15:10:00', 'c9d0e1f2a3b45678345678901234567834567890'),
('pr-010', 'issue-010', 'mergée', '2024-01-23 10:30:00', 'd0e1f2a3b4c56789456789012345678945678901'),
('pr-011', 'issue-011', 'mergée', '2024-01-24 14:20:00', 'e1f2a3b4c5d67890567890123456789056789012'),
('pr-012', 'issue-012', 'mergée', '2024-02-06 11:45:00', 'f2a3b4c5d6e78901678901234567890167890123'),
('pr-013', 'issue-013', 'mergée', '2024-02-07 16:00:00', 'a3b4c5d6e7f89012789012345678901278901234'),
('pr-014', 'issue-014', 'mergée', '2024-02-12 09:15:00', 'b4c5d6e7f8a90123890123456789012389012345'),
('pr-015', 'issue-015', 'mergée', '2024-02-18 13:30:00', 'c5d6e7f8a9b01234901234567890123490123456'),
('pr-016', 'issue-016', 'ouverte', NULL, 'd6e7f8a9b0c12345012345678901234501234567'),
('pr-017', 'issue-017', 'mergée', '2024-01-17 10:00:00', 'e7f8a9b0c1d23456123456789012345612345678'),
('pr-018', 'issue-018', 'mergée', '2024-01-18 14:30:00', 'f8a9b0c1d2e34567234567890123456723456789'),
('pr-019', 'issue-019', 'mergée', '2024-02-01 11:00:00', 'a9b0c1d2e3f45678345678901234567834567890'),
('pr-020', 'issue-020', 'mergée', '2024-02-02 15:20:00', 'b0c1d2e3f4a56789456789012345678945678901');

-- ============================================
-- 10. Insertion dans BUILD (20 lignes)
-- ============================================
INSERT INTO BUILD (id_build, id_pr, statut_build, couverture_tests) VALUES
('build-001', 'pr-001', 'succès', 87.50),
('build-002', 'pr-002', 'succès', 92.30),
('build-003', 'pr-003', 'succès', 85.70),
('build-004', 'pr-004', 'succès', 89.20),
('build-005', 'pr-005', 'échec', 45.60),
('build-006', 'pr-006', 'succès', 91.80),
('build-007', 'pr-007', 'succès', 88.40),
('build-008', 'pr-008', 'succès', 93.10),
('build-009', 'pr-009', 'succès', 93.50),
('build-010', 'pr-010', 'succès', 90.20),
('build-011', 'pr-011', 'succès', 86.90),
('build-012', 'pr-012', 'succès', 94.30),
('build-013', 'pr-013', 'succès', 88.70),
('build-014', 'pr-014', 'succès', 91.40),
('build-015', 'pr-015', 'succès', 89.60),
('build-016', 'pr-016', 'annulé', 0.00),
('build-017', 'pr-017', 'succès', 95.20),
('build-018', 'pr-018', 'succès', 92.80),
('build-019', 'pr-019', 'succès', 90.50),
('build-020', 'pr-020', 'succès', 87.30);

-- ============================================
-- 11. Insertion dans DEPLOIEMENT (15 lignes)
-- ============================================
INSERT INTO DEPLOIEMENT (id_deploiement, id_build, id_projet, version_appli, environnement, date_debut_deploiement, statut_deploiement) VALUES
('deploy-001', 'build-001', 'proj-001', '1.0.0', 'dev', '2024-01-18 15:00:00', 'succès'),
('deploy-002', 'build-002', 'proj-001', '1.0.1', 'test', '2024-01-19 11:00:00', 'succès'),
('deploy-003', 'build-003', 'proj-001', '1.0.2', 'stage', '2024-01-20 17:30:00', 'succès'),
('deploy-004', 'build-004', 'proj-001', '1.1.0', 'prod', '2024-02-01 12:00:00', 'succès'),
('deploy-005', 'build-006', 'proj-001', '1.1.1', 'prod', '2024-02-05 10:00:00', 'échec'),
('deploy-006', 'build-009', 'proj-002', '2.0.0', 'dev', '2024-01-22 16:00:00', 'succès'),
('deploy-007', 'build-010', 'proj-002', '2.0.1', 'test', '2024-01-23 11:00:00', 'succès'),
('deploy-008', 'build-011', 'proj-002', '2.0.2', 'stage', '2024-01-24 15:00:00', 'succès'),
('deploy-009', 'build-012', 'proj-002', '2.1.0', 'prod', '2024-02-06 13:00:00', 'succès'),
('deploy-010', 'build-014', 'proj-002', '2.2.0', 'prod', '2024-02-12 10:00:00', 'échec'),
('deploy-011', 'build-017', 'proj-003', '3.0.0', 'dev', '2024-01-17 11:00:00', 'succès'),
('deploy-012', 'build-018', 'proj-003', '3.0.1', 'test', '2024-01-18 15:00:00', 'succès'),
('deploy-013', 'build-019', 'proj-003', '3.1.0', 'stage', '2024-02-01 12:00:00', 'succès'),
('deploy-014', 'build-020', 'proj-003', '3.1.0', 'prod', '2024-02-02 16:00:00', 'succès'),
('deploy-015', 'build-019', 'proj-003', '3.1.1', 'prod', '2024-02-10 09:00:00', 'échec');

-- ============================================
-- 12. Insertion dans INCIDENT (8 lignes)
-- ============================================
INSERT INTO INCIDENT (id_incident, id_deploiement, severite, date_debut_incident, date_fin_incident, resume_post_mortem) VALUES
('incident-001', 'deploy-005', 'SEV1', '2024-02-05 10:30:00', '2024-02-05 12:15:00', 'Erreur migration base données - rollback automatique échoué'),
('incident-002', 'deploy-004', 'SEV3', '2024-02-01 14:00:00', '2024-02-01 14:45:00', 'Timeout sporadiques sur API paiement'),
('incident-003', 'deploy-010', 'SEV2', '2024-02-12 10:15:00', '2024-02-12 13:30:00', 'Service OAuth2 non démarré, dépendance manquante'),
('incident-004', 'deploy-010', 'SEV1', '2024-02-12 14:00:00', '2024-02-12 15:45:00', 'Fuite mémoire dans Python worker'),
('incident-005', 'deploy-015', 'SEV2', '2024-02-10 09:20:00', '2024-02-10 11:00:00', 'Connexion base données perdue'),
('incident-006', 'deploy-013', 'SEV3', '2024-02-01 13:00:00', '2024-02-01 13:30:00', 'Logs non collectés par monitoring'),
('incident-007', 'deploy-009', 'SEV4', '2024-02-06 15:00:00', '2024-02-06 15:15:00', 'Lenteur requêtes analytics'),
('incident-008', 'deploy-014', 'SEV3', '2024-02-02 17:30:00', '2024-02-02 18:00:00', 'Dashboard affiche données obsolètes');

-- ============================================
-- 13. Insertion dans ACTION_AMELIORATION (12 lignes)
-- ============================================
INSERT INTO ACTION_AMELIORATION (id_action, id_incident, description_action, statut_action) VALUES
('action-001', 'incident-001', 'Ajouter tests de migration en pré-production', 'terminée'),
('action-002', 'incident-001', 'Mettre en place blue-green deployment', 'terminée'),
('action-003', 'incident-002', 'Revoir configuration Redis et timeout', 'terminée'),
('action-004', 'incident-003', 'Automatiser vérification dépendances Docker', 'en cours'),
('action-005', 'incident-003', 'Créer dashboard monitoring services critiques', 'terminée'),
('action-006', 'incident-004', 'Implémenter memory profiling pipeline Python', 'en cours'),
('action-007', 'incident-004', 'Augmenter limites mémoire containers', 'terminée'),
('action-008', 'incident-005', 'Configurer pool connexions avec retry', 'terminée'),
('action-009', 'incident-006', 'Corriger configuration Filebeat', 'terminée'),
('action-010', 'incident-007', 'Audit complet des index base données', 'en cours'),
('action-011', 'incident-008', 'Implémenter stratégie cache-aside', 'ouverte'),
('action-012', 'incident-004', 'Documentation Python memory best practices', 'ouverte');

-- ============================================
-- 14. Insertion dans CONCERNER (8 lignes)
-- ============================================
INSERT INTO CONCERNER (id_adr, id_service) VALUES
('adr-001', 'srv-001'),
('adr-002', 'srv-002'),
('adr-003', 'srv-003'),
('adr-004', 'srv-004'),
('adr-005', 'srv-005'),
('adr-005', 'srv-006'),
('adr-006', 'srv-005'),
('adr-006', 'srv-006');

-- ============================================
-- 15. Insertion dans CONTIENT_SERVICE (6 lignes)
-- ============================================
INSERT INTO CONTIENT_SERVICE (id_projet, id_service) VALUES
('proj-001', 'srv-001'),
('proj-001', 'srv-002'),
('proj-002', 'srv-003'),
('proj-002', 'srv-004'),
('proj-003', 'srv-005'),
('proj-003', 'srv-006');

-- ============================================
-- 16. Insertion dans AVOIR_INDICATEURS_DORA (6 lignes)
-- ============================================
INSERT INTO AVOIR_INDICATEURS_DORA (id_dora, id_projet) VALUES
('dora-001', 'proj-001'),
('dora-002', 'proj-001'),
('dora-003', 'proj-002'),
('dora-004', 'proj-002'),
('dora-005', 'proj-003'),
('dora-006', 'proj-003');

-- ============================================
-- 17. Insertion dans CONTIENT_EPIC (6 lignes)
-- ============================================
INSERT INTO CONTIENT_EPIC (id_projet, id_epic) VALUES
('proj-001', 'epic-001'),
('proj-001', 'epic-002'),
('proj-002', 'epic-003'),
('proj-002', 'epic-004'),
('proj-003', 'epic-005'),
('proj-003', 'epic-006');

-- ============================================
-- 18. Insertion dans CONTIENT_STORY (18 lignes)
-- ============================================
INSERT INTO CONTIENT_STORY (id_epic, id_story) VALUES
('epic-001', 'story-001'),
('epic-001', 'story-002'),
('epic-002', 'story-003'),
('epic-002', 'story-004'),
('epic-001', 'story-005'),
('epic-002', 'story-006'),
('epic-003', 'story-007'),
('epic-004', 'story-008'),
('epic-003', 'story-009'),
('epic-004', 'story-010'),
('epic-003', 'story-011'),
('epic-004', 'story-012'),
('epic-005', 'story-013'),
('epic-005', 'story-014'),
('epic-006', 'story-015'),
('epic-006', 'story-016'),
('epic-005', 'story-017'),
('epic-006', 'story-018');

-- ============================================
-- 19. Insertion dans AVAIT (24 lignes)
-- ============================================
INSERT INTO AVAIT (id_story, id_issue) VALUES
('story-001', 'issue-001'),
('story-001', 'issue-002'),
('story-002', 'issue-003'),
('story-003', 'issue-004'),
('story-003', 'issue-005'),
('story-004', 'issue-006'),
('story-005', 'issue-007'),
('story-006', 'issue-008'),
('story-007', 'issue-009'),
('story-008', 'issue-010'),
('story-008', 'issue-011'),
('story-009', 'issue-012'),
('story-010', 'issue-013'),
('story-011', 'issue-014'),
('story-012', 'issue-015'),
('story-012', 'issue-016'),
('story-013', 'issue-017'),
('story-014', 'issue-018'),
('story-015', 'issue-019'),
('story-016', 'issue-020'),
('story-017', 'issue-021'),
('story-017', 'issue-022'),
('story-018', 'issue-023'),
('story-014', 'issue-024');

-- ============================================
-- 20. Insertion dans GENERER (20 lignes)
-- ============================================
INSERT INTO GENERER (id_issue, id_pr) VALUES
('issue-001', 'pr-001'),
('issue-002', 'pr-002'),
('issue-003', 'pr-003'),
('issue-004', 'pr-004'),
('issue-005', 'pr-005'),
('issue-006', 'pr-006'),
('issue-007', 'pr-007'),
('issue-008', 'pr-008'),
('issue-009', 'pr-009'),
('issue-010', 'pr-010'),
('issue-011', 'pr-011'),
('issue-012', 'pr-012'),
('issue-013', 'pr-013'),
('issue-014', 'pr-014'),
('issue-015', 'pr-015'),
('issue-016', 'pr-016'),
('issue-017', 'pr-017'),
('issue-018', 'pr-018'),
('issue-019', 'pr-019'),
('issue-020', 'pr-020');

-- ============================================
-- 21. Insertion dans DECLENCHE_BUILD (20 lignes)
-- ============================================
INSERT INTO DECLENCHE_BUILD (id_pr, id_build) VALUES
('pr-001', 'build-001'),
('pr-002', 'build-002'),
('pr-003', 'build-003'),
('pr-004', 'build-004'),
('pr-005', 'build-005'),
('pr-006', 'build-006'),
('pr-007', 'build-007'),
('pr-008', 'build-008'),
('pr-009', 'build-009'),
('pr-010', 'build-010'),
('pr-011', 'build-011'),
('pr-012', 'build-012'),
('pr-013', 'build-013'),
('pr-014', 'build-014'),
('pr-015', 'build-015'),
('pr-016', 'build-016'),
('pr-017', 'build-017'),
('pr-018', 'build-018'),
('pr-019', 'build-019'),
('pr-020', 'build-020');

-- ============================================
-- 22. Insertion dans DEPLOY_DE (15 lignes)
-- ============================================
INSERT INTO DEPLOY_DE (id_deploiement, id_build) VALUES
('deploy-001', 'build-001'),
('deploy-002', 'build-002'),
('deploy-003', 'build-003'),
('deploy-004', 'build-004'),
('deploy-005', 'build-006'),
('deploy-006', 'build-009'),
('deploy-007', 'build-010'),
('deploy-008', 'build-011'),
('deploy-009', 'build-012'),
('deploy-010', 'build-014'),
('deploy-011', 'build-017'),
('deploy-012', 'build-018'),
('deploy-013', 'build-019'),
('deploy-014', 'build-020'),
('deploy-015', 'build-019');

-- ============================================
-- 23. Insertion dans PLUSIEURS_INCIDENTS (8 lignes)
-- ============================================
INSERT INTO PLUSIEURS_INCIDENTS (id_deploiement, id_incident) VALUES
('deploy-005', 'incident-001'),
('deploy-004', 'incident-002'),
('deploy-010', 'incident-003'),
('deploy-010', 'incident-004'),
('deploy-015', 'incident-005'),
('deploy-013', 'incident-006'),
('deploy-009', 'incident-007'),
('deploy-014', 'incident-008');

-- ============================================
-- 24. Insertion dans GENERER_AMELIORATION (12 lignes)
-- ============================================
INSERT INTO GENERER_AMELIORATION (id_incident, id_action) VALUES
('incident-001', 'action-001'),
('incident-001', 'action-002'),
('incident-002', 'action-003'),
('incident-003', 'action-004'),
('incident-003', 'action-005'),
('incident-004', 'action-006'),
('incident-004', 'action-007'),
('incident-005', 'action-008'),
('incident-006', 'action-009'),
('incident-007', 'action-010'),
('incident-008', 'action-011'),
('incident-004', 'action-012');

-- ============================================
-- Vérification des insertions
-- ============================================
SELECT 'PROJET' AS table_name, COUNT(*) AS nb_lignes FROM PROJET
UNION ALL
SELECT 'SERVICE', COUNT(*) FROM SERVICE
UNION ALL
SELECT 'ADR', COUNT(*) FROM ADR
UNION ALL
SELECT 'INDICATEUR_DORA', COUNT(*) FROM INDICATEUR_DORA
UNION ALL
SELECT 'EPIC', COUNT(*) FROM EPIC
UNION ALL
SELECT 'SPRINT', COUNT(*) FROM SPRINT
UNION ALL
SELECT 'STORY', COUNT(*) FROM STORY
UNION ALL
SELECT 'ISSUE', COUNT(*) FROM ISSUE
UNION ALL
SELECT 'PULL_REQUEST', COUNT(*) FROM PULL_REQUEST
UNION ALL
SELECT 'BUILD', COUNT(*) FROM BUILD
UNION ALL
SELECT 'DEPLOIEMENT', COUNT(*) FROM DEPLOIEMENT
UNION ALL
SELECT 'INCIDENT', COUNT(*) FROM INCIDENT
UNION ALL
SELECT 'ACTION_AMELIORATION', COUNT(*) FROM ACTION_AMELIORATION
UNION ALL
SELECT 'CONCERNER', COUNT(*) FROM CONCERNER
UNION ALL
SELECT 'CONTIENT_SERVICE', COUNT(*) FROM CONTIENT_SERVICE
UNION ALL
SELECT 'AVOIR_INDICATEURS_DORA', COUNT(*) FROM AVOIR_INDICATEURS_DORA
UNION ALL
SELECT 'CONTIENT_EPIC', COUNT(*) FROM CONTIENT_EPIC
UNION ALL
SELECT 'CONTIENT_STORY', COUNT(*) FROM CONTIENT_STORY
UNION ALL
SELECT 'AVAIT', COUNT(*) FROM AVAIT
UNION ALL
SELECT 'GENERER', COUNT(*) FROM GENERER
UNION ALL
SELECT 'DECLENCHE_BUILD', COUNT(*) FROM DECLENCHE_BUILD
UNION ALL
SELECT 'DEPLOY_DE', COUNT(*) FROM DEPLOY_DE
UNION ALL
SELECT 'PLUSIEURS_INCIDENTS', COUNT(*) FROM PLUSIEURS_INCIDENTS
UNION ALL
SELECT 'GENERER_AMELIORATION', COUNT(*) FROM GENERER_AMELIORATION;