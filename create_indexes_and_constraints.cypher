// ============================================================================
// Neo4j Index und Constraint Erstellungs-Script
// ============================================================================
// Dieses Script erstellt alle benötigten Indizes und Constraints für eine
// leere Neo4j-Datenbank.
//
// Ausführungshinweise:
// - Führen Sie dieses Script in einer leeren Neo4j-Datenbank aus
// - Die Constraints erstellen automatisch die zugehörigen UNIQUE Indizes
// - LOOKUP Indizes werden automatisch von Neo4j verwaltet
// ============================================================================


// ============================================================================
// UNIQUENESS CONSTRAINTS
// ============================================================================
// Diese Constraints erstellen automatisch die entsprechenden UNIQUE BTREE Indizes

// Constraint für Aenderung.property
CREATE CONSTRAINT unique_aenderung_property IF NOT EXISTS
FOR (n:Aenderung)
REQUIRE n.property IS UNIQUE;

// Constraint für Import.id
CREATE CONSTRAINT unique_import_id IF NOT EXISTS
FOR (n:Import)
REQUIRE n.id IS UNIQUE;

// Constraint für Projekte.Reference_ID
CREATE CONSTRAINT unique_projekte_reference_id IF NOT EXISTS
FOR (n:Projekte)
REQUIRE n.Reference_ID IS UNIQUE;


// ============================================================================
// NONUNIQUE BTREE INDIZES
// ============================================================================
// Diese Indizes verbessern die Abfrageleistung

// Index für Aenderung.timestamp
CREATE INDEX aenderung_timestamp_index IF NOT EXISTS
FOR (n:Aenderung)
ON (n.timestamp);

// Composite Index für Aenderung (timestamp, property)
CREATE INDEX aenderung_timestamp_property_index IF NOT EXISTS
FOR (n:Aenderung)
ON (n.timestamp, n.property);

// Index für Import.timestamp
CREATE INDEX import_timestamp_index IF NOT EXISTS
FOR (n:Import)
ON (n.timestamp);

// Index für Projekte.last_updated
CREATE INDEX projekte_last_updated_index IF NOT EXISTS
FOR (n:Projekte)
ON (n.last_updated);

// Index für Projekte.Project_Status
CREATE INDEX projekte_status_index IF NOT EXISTS
FOR (n:Projekte)
ON (n.Project_Status);


// ============================================================================
// HINWEIS: LOOKUP INDIZES
// ============================================================================
// Token Lookup Indizes (für Nodes und Relationships) werden automatisch
// von Neo4j 5.0+ erstellt und verwaltet. Diese müssen nicht manuell
// angelegt werden:
// - Node Token Lookup Index (index_343aff4e)
// - Relationship Token Lookup Index (index_f7700477)
// ============================================================================


// ============================================================================
// VERIFIZIERUNG
// ============================================================================
// Um die erstellten Indizes und Constraints zu überprüfen, führen Sie aus:
//
// SHOW INDEXES;
// SHOW CONSTRAINTS;
// ============================================================================
