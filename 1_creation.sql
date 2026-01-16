-- Table PROJET
CREATE TABLE PROJET (
    id_projet VARCHAR(36) PRIMARY KEY,
    nom_projet VARCHAR(100) NOT NULL,
    statut_projet VARCHAR(20) NOT NULL CHECK (statut_projet IN ('idée', 'actif', 'gelé', 'clos')),
    proprietaire_projet VARCHAR(80) NOT NULL,
    url_depot_code VARCHAR(2000) NOT NULL
);

-- Table SERVICE
CREATE TABLE SERVICE (
    id_service VARCHAR(30) PRIMARY KEY,
    id_projet VARCHAR(30) NOT NULL,
    nom_service VARCHAR(50) NOT NULL,
    FOREIGN KEY (id_projet) REFERENCES PROJET(id_projet) ON DELETE CASCADE
);

-- Table ADR
CREATE TABLE ADR (
    id_adr VARCHAR(30) PRIMARY KEY,
    id_projet VARCHAR(30) NOT NULL,
    version_adr INT NOT NULL CHECK (version_adr > 0),
    statut_adr VARCHAR(20) NOT NULL CHECK (statut_adr IN ('proposée', 'acceptée', 'rejetée', 'obsolète')),
    FOREIGN KEY (id_projet) REFERENCES PROJET(id_projet) ON DELETE CASCADE
);

-- Table INDICATEUR_DORA
CREATE TABLE INDICATEUR_DORA (
    id_dora VARCHAR(30) PRIMARY KEY,
    id_projet VARCHAR(30) NOT NULL,
    lead_time DECIMAL(6,2) CHECK (lead_time >= 0),
    FOREIGN KEY (id_projet) REFERENCES PROJET(id_projet) ON DELETE CASCADE
);

-- Table EPIC
CREATE TABLE EPIC (
    id_epic VARCHAR(30) PRIMARY KEY,
    id_projet VARCHAR(30) NOT NULL,
    titre_epic VARCHAR(150) NOT NULL,
    FOREIGN KEY (id_projet) REFERENCES PROJET(id_projet) ON DELETE CASCADE
);

-- Table SPRINT
CREATE TABLE SPRINT (
    id_sprint VARCHAR(30) PRIMARY KEY,
    id_projet VARCHAR(30) NOT NULL,
    nom_sprint VARCHAR(80) NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,
    FOREIGN KEY (id_projet) REFERENCES PROJET(id_projet) ON DELETE CASCADE,
    CHECK (date_fin >= date_debut)
);


-- Table STORY
CREATE TABLE STORY (
    id_story VARCHAR(30) PRIMARY KEY,
    id_epic VARCHAR(30) NOT NULL,
    id_sprint VARCHAR(30),
    titre_story VARCHAR(150) NOT NULL,
    criteres_acceptation VARCHAR(1500) NOT NULL,
    priorite VARCHAR(10) NOT NULL CHECK (priorite IN ('P1', 'P2', 'P3', 'P4', 'P5')),
    estimation_points INT CHECK (estimation_points >= 0 AND estimation_points <= 999),
    FOREIGN KEY (id_epic) REFERENCES EPIC(id_epic) ON DELETE CASCADE,
    FOREIGN KEY (id_sprint) REFERENCES SPRINT(id_sprint) ON DELETE SET NULL
);

-- Table ISSUE
CREATE TABLE ISSUE (
    id_issue VARCHAR(30) PRIMARY KEY,
    id_story VARCHAR(30) NOT NULL,
    type_issue VARCHAR(20) NOT NULL CHECK (type_issue IN ('bug', 'feature', 'chore')),
    FOREIGN KEY (id_story) REFERENCES STORY(id_story) ON DELETE CASCADE
);

-- Table PULL_REQUEST
CREATE TABLE PULL_REQUEST (
    id_pr VARCHAR(30) PRIMARY KEY,
    id_issue VARCHAR(30) NOT NULL,
    statut_pr VARCHAR(15) NOT NULL CHECK (statut_pr IN ('ouverte', 'fermée', 'mergée')),
    date_fusion DATETIME,
    commit_sha VARCHAR(64) NOT NULL,
    FOREIGN KEY (id_issue) REFERENCES ISSUE(id_issue) ON DELETE CASCADE
);

-- Table BUILD
CREATE TABLE BUILD (
    id_build VARCHAR(30) PRIMARY KEY,
    id_pr VARCHAR(30) NOT NULL,
    statut_build VARCHAR(15) NOT NULL CHECK (statut_build IN ('succès', 'échec', 'annulé')),
    couverture_tests DECIMAL(5,2) CHECK (couverture_tests >= 0 AND couverture_tests <= 100),
    FOREIGN KEY (id_pr) REFERENCES PULL_REQUEST(id_pr) ON DELETE CASCADE
);

-- Table DEPLOIEMENT
CREATE TABLE DEPLOIEMENT (
    id_deploiement VARCHAR(30) PRIMARY KEY,
    id_build VARCHAR(30) NOT NULL,
    id_projet VARCHAR(30) NOT NULL,
    version_appli VARCHAR(20) NOT NULL,
    environnement VARCHAR(10) NOT NULL CHECK (environnement IN ('dev', 'test', 'stage', 'prod')),
    date_debut_deploiement DATETIME NOT NULL,
    statut_deploiement VARCHAR(10) NOT NULL CHECK (statut_deploiement IN ('succès', 'échec')),
    FOREIGN KEY (id_build) REFERENCES BUILD(id_build) ON DELETE CASCADE,
    FOREIGN KEY (id_projet) REFERENCES PROJET(id_projet) ON DELETE CASCADE
);

-- ============================================
-- Table INCIDENT
-- ============================================
CREATE TABLE INCIDENT (
    id_incident VARCHAR(30) PRIMARY KEY,
    id_deploiement VARCHAR(30) NOT NULL,
    severite VARCHAR(10) NOT NULL CHECK (severite IN ('SEV1', 'SEV2', 'SEV3', 'SEV4')),
    date_debut_incident DATETIME NOT NULL,
    date_fin_incident DATETIME,
    resume_post_mortem VARCHAR(800),
    FOREIGN KEY (id_deploiement) REFERENCES DEPLOIEMENT(id_deploiement) ON DELETE CASCADE,
    CHECK (date_fin_incident IS NULL OR date_fin_incident >= date_debut_incident)
);

-- Table ACTION_AMELIORATION
CREATE TABLE ACTION_AMELIORATION (
    id_action VARCHAR(30) PRIMARY KEY,
    id_incident VARCHAR(30) NOT NULL,
    description_action TEXT NOT NULL,
    statut_action VARCHAR(20) NOT NULL CHECK (statut_action IN ('ouverte', 'en cours', 'terminée', 'annulée')),
    FOREIGN KEY (id_incident) REFERENCES INCIDENT(id_incident) ON DELETE CASCADE
);

-- Tables associatives (relations N:M)
CREATE TABLE CONCERNER (
    id_adr VARCHAR(30),
    id_service VARCHAR(30),
    PRIMARY KEY (id_adr, id_service),
    FOREIGN KEY (id_adr) REFERENCES ADR(id_adr) ON DELETE CASCADE,
    FOREIGN KEY (id_service) REFERENCES SERVICE(id_service) ON DELETE CASCADE
);

CREATE TABLE CONTIENT_SERVICE (
    id_projet VARCHAR(30),
    id_service VARCHAR(30),
    PRIMARY KEY (id_projet, id_service),
    FOREIGN KEY (id_projet) REFERENCES PROJET(id_projet) ON DELETE CASCADE,
    FOREIGN KEY (id_service) REFERENCES SERVICE(id_service) ON DELETE CASCADE
);

CREATE TABLE AVOIR_INDICATEURS_DORA (
    id_dora VARCHAR(30),
    id_projet VARCHAR(30),
    PRIMARY KEY (id_dora, id_projet),
    FOREIGN KEY (id_dora) REFERENCES INDICATEUR_DORA(id_dora) ON DELETE CASCADE,
    FOREIGN KEY (id_projet) REFERENCES PROJET(id_projet) ON DELETE CASCADE
);

CREATE TABLE CONTIENT_EPIC (
    id_projet VARCHAR(30),
    id_epic VARCHAR(30),
    PRIMARY KEY (id_projet, id_epic),
    FOREIGN KEY (id_projet) REFERENCES PROJET(id_projet) ON DELETE CASCADE,
    FOREIGN KEY (id_epic) REFERENCES EPIC(id_epic) ON DELETE CASCADE
);

CREATE TABLE CONTIENT_STORY (
    id_epic VARCHAR(30),
    id_story VARCHAR(30),
    PRIMARY KEY (id_epic, id_story),
    FOREIGN KEY (id_epic) REFERENCES EPIC(id_epic) ON DELETE CASCADE,
    FOREIGN KEY (id_story) REFERENCES STORY(id_story) ON DELETE CASCADE
);

CREATE TABLE AVAIT (
    id_story VARCHAR(30),
    id_issue VARCHAR(30),
    PRIMARY KEY (id_story, id_issue),
    FOREIGN KEY (id_story) REFERENCES STORY(id_story) ON DELETE CASCADE,
    FOREIGN KEY (id_issue) REFERENCES ISSUE(id_issue) ON DELETE CASCADE
);

CREATE TABLE GENERER (
    id_issue VARCHAR(30),
    id_pr VARCHAR(30),
    PRIMARY KEY (id_issue, id_pr),
    FOREIGN KEY (id_issue) REFERENCES ISSUE(id_issue) ON DELETE CASCADE,
    FOREIGN KEY (id_pr) REFERENCES PULL_REQUEST(id_pr) ON DELETE CASCADE
);

CREATE TABLE DECLENCHE_BUILD (
    id_pr VARCHAR(30),
    id_build VARCHAR(30),
    PRIMARY KEY (id_pr, id_build),
    FOREIGN KEY (id_pr) REFERENCES PULL_REQUEST(id_pr) ON DELETE CASCADE,
    FOREIGN KEY (id_build) REFERENCES BUILD(id_build) ON DELETE CASCADE
);

CREATE TABLE DEPLOY_DE (
    id_deploiement VARCHAR(30),
    id_build VARCHAR(30),
    PRIMARY KEY (id_deploiement, id_build),
    FOREIGN KEY (id_deploiement) REFERENCES DEPLOIEMENT(id_deploiement) ON DELETE CASCADE,
    FOREIGN KEY (id_build) REFERENCES BUILD(id_build) ON DELETE CASCADE
);

CREATE TABLE PLUSIEURS_INCIDENTS (
    id_deploiement VARCHAR(30),
    id_incident VARCHAR(30),
    PRIMARY KEY (id_deploiement, id_incident),
    FOREIGN KEY (id_deploiement) REFERENCES DEPLOIEMENT(id_deploiement) ON DELETE CASCADE,
    FOREIGN KEY (id_incident) REFERENCES INCIDENT(id_incident) ON DELETE CASCADE
);

CREATE TABLE GENERER_AMELIORATION (
    id_incident VARCHAR(30),
    id_action VARCHAR(30),
    PRIMARY KEY (id_incident, id_action),
    FOREIGN KEY (id_incident) REFERENCES INCIDENT(id_incident) ON DELETE CASCADE,
    FOREIGN KEY (id_action) REFERENCES ACTION_AMELIORATION(id_action) ON DELETE CASCADE
);