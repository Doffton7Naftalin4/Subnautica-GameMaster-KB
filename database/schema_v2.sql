-- Subnautica GameMaster Knowledge Base
-- SQLite schema v2.0
-- UTF-8. Requires SQLite with FTS5 enabled.
PRAGMA foreign_keys = ON;
PRAGMA journal_mode = WAL;
PRAGMA user_version = 2;

BEGIN;

CREATE TABLE IF NOT EXISTS games (
  id INTEGER PRIMARY KEY,
  code TEXT NOT NULL UNIQUE,
  title TEXT NOT NULL,
  edition TEXT,
  notes TEXT
);
INSERT OR IGNORE INTO games(code,title,edition) VALUES
 ('SN','Subnautica','Original game'),
 ('BZ','Subnautica: Below Zero','Standalone game'),
 ('SN2','Subnautica 2','Early Access; version-dependent');

CREATE TABLE IF NOT EXISTS sources (
  id INTEGER PRIMARY KEY,
  url TEXT,
  title TEXT NOT NULL,
  publisher TEXT,
  source_type TEXT NOT NULL DEFAULT 'wiki'
    CHECK(source_type IN ('wiki','official','game_file','in_game','community','other')),
  accessed_at TEXT,
  game_id INTEGER REFERENCES games(id),
  version_label TEXT,
  reliability TEXT NOT NULL DEFAULT 'unassessed'
    CHECK(reliability IN ('high','medium','low','unassessed')),
  notes TEXT
);

-- One canonical row per named thing. All subtype tables point here.
CREATE TABLE IF NOT EXISTS entities (
  id INTEGER PRIMARY KEY,
  game_id INTEGER NOT NULL REFERENCES games(id),
  entity_type TEXT NOT NULL CHECK(entity_type IN
    ('item','resource','creature','flora','biome','location','vehicle','technology',
     'structure','recipe','mechanic','pda_entry','event','egg','fragment')),
  canonical_name TEXT NOT NULL,
  name_en TEXT,
  short_description TEXT,
  description TEXT,
  confidence TEXT NOT NULL DEFAULT 'unknown'
    CHECK(confidence IN ('confirmed','probable','unknown','version-dependent')),
  verified INTEGER NOT NULL DEFAULT 0 CHECK(verified IN (0,1)),
  version_from TEXT,
  version_to TEXT,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(game_id, entity_type, canonical_name)
);
CREATE INDEX IF NOT EXISTS idx_entities_game_type ON entities(game_id,entity_type);
CREATE INDEX IF NOT EXISTS idx_entities_name ON entities(canonical_name);

CREATE TABLE IF NOT EXISTS aliases (
  id INTEGER PRIMARY KEY,
  entity_id INTEGER NOT NULL REFERENCES entities(id) ON DELETE CASCADE,
  alias TEXT NOT NULL,
  language TEXT NOT NULL DEFAULT 'ru',
  alias_type TEXT NOT NULL DEFAULT 'synonym'
    CHECK(alias_type IN ('synonym','translation','abbreviation','misspelling','former_name')),
  UNIQUE(entity_id,alias,language)
);
CREATE INDEX IF NOT EXISTS idx_aliases_text ON aliases(alias);

CREATE TABLE IF NOT EXISTS entity_sources (
  id INTEGER PRIMARY KEY,
  entity_id INTEGER NOT NULL REFERENCES entities(id) ON DELETE CASCADE,
  source_id INTEGER NOT NULL REFERENCES sources(id),
  fact_key TEXT NOT NULL DEFAULT 'general',
  quote_or_evidence TEXT,
  confidence TEXT NOT NULL DEFAULT 'unknown'
    CHECK(confidence IN ('confirmed','probable','unknown','version-dependent')),
  verified INTEGER NOT NULL DEFAULT 0 CHECK(verified IN (0,1)),
  UNIQUE(entity_id,source_id,fact_key)
);
CREATE INDEX IF NOT EXISTS idx_entity_sources_entity ON entity_sources(entity_id);

CREATE TABLE IF NOT EXISTS item_details (
  entity_id INTEGER PRIMARY KEY REFERENCES entities(id) ON DELETE CASCADE,
  category TEXT,
  stack_size INTEGER,
  mass REAL,
  energy_capacity REAL,
  charge_behavior TEXT,
  equipment_slot TEXT,
  obtained_by TEXT,
  uses TEXT,
  durability REAL,
  extra_json TEXT CHECK(extra_json IS NULL OR json_valid(extra_json))
);

CREATE TABLE IF NOT EXISTS recipe_details (
  entity_id INTEGER PRIMARY KEY REFERENCES entities(id) ON DELETE CASCADE,
  output_entity_id INTEGER REFERENCES entities(id),
  output_qty REAL NOT NULL DEFAULT 1,
  crafting_station TEXT,
  crafting_time_seconds REAL,
  unlock_condition TEXT,
  notes TEXT
);
CREATE INDEX IF NOT EXISTS idx_recipe_output ON recipe_details(output_entity_id);

-- One row per ingredient. Ingredient can be any entity (resource, item, creature product).
CREATE TABLE IF NOT EXISTS recipe_ingredients (
  id INTEGER PRIMARY KEY,
  recipe_entity_id INTEGER NOT NULL REFERENCES recipe_details(entity_id) ON DELETE CASCADE,
  ingredient_entity_id INTEGER NOT NULL REFERENCES entities(id),
  quantity REAL NOT NULL CHECK(quantity > 0),
  consumed INTEGER NOT NULL DEFAULT 1 CHECK(consumed IN (0,1)),
  UNIQUE(recipe_entity_id,ingredient_entity_id)
);
CREATE INDEX IF NOT EXISTS idx_recipe_ingredient ON recipe_ingredients(ingredient_entity_id);

CREATE TABLE IF NOT EXISTS biome_details (
  entity_id INTEGER PRIMARY KEY REFERENCES entities(id) ON DELETE CASCADE,
  depth_min_m REAL,
  depth_max_m REAL,
  seabed_y_min REAL,
  seabed_y_max REAL,
  area_km2 REAL,
  length_m REAL,
  width_m REAL,
  bbox_x_min REAL, bbox_x_max REAL, bbox_z_min REAL, bbox_z_max REAL,
  geometry_status TEXT NOT NULL DEFAULT 'unknown'
    CHECK(geometry_status IN ('unknown','approximate','raster_measured','surveyed','official')),
  terrain TEXT,
  climate TEXT,
  hazards TEXT,
  resources TEXT,
  map_version TEXT,
  geometry_json TEXT CHECK(geometry_json IS NULL OR json_valid(geometry_json)),
  CHECK(depth_min_m IS NULL OR depth_max_m IS NULL OR depth_min_m <= depth_max_m),
  CHECK(length_m IS NULL OR length_m >= 0),
  CHECK(width_m IS NULL OR width_m >= 0),
  CHECK(area_km2 IS NULL OR area_km2 >= 0)
);

CREATE TABLE IF NOT EXISTS creature_details (
  entity_id INTEGER PRIMARY KEY REFERENCES entities(id) ON DELETE CASCADE,
  behavior TEXT,
  aggression TEXT,
  size_m REAL,
  health REAL,
  damage REAL,
  depth_min_m REAL,
  depth_max_m REAL,
  diet TEXT,
  habitat_notes TEXT,
  defensive_methods TEXT,
  spawn_conditions TEXT,
  stats_json TEXT CHECK(stats_json IS NULL OR json_valid(stats_json))
);

CREATE TABLE IF NOT EXISTS location_details (
  entity_id INTEGER PRIMARY KEY REFERENCES entities(id) ON DELETE CASCADE,
  location_type TEXT,
  biome_entity_id INTEGER REFERENCES entities(id),
  x REAL, y REAL, z REAL,
  depth_m REAL,
  radius_m REAL,
  contents TEXT,
  access_notes TEXT,
  coordinate_system TEXT,
  coordinate_confidence TEXT DEFAULT 'unknown'
    CHECK(coordinate_confidence IN ('confirmed','approximate','unknown'))
);
CREATE INDEX IF NOT EXISTS idx_location_biome ON location_details(biome_entity_id);

CREATE TABLE IF NOT EXISTS vehicle_details (
  entity_id INTEGER PRIMARY KEY REFERENCES entities(id) ON DELETE CASCADE,
  length_m REAL, width_m REAL, height_m REAL,
  max_depth_m REAL,
  crush_depth_m REAL,
  health REAL,
  power_source TEXT,
  speed_m_s REAL,
  seats INTEGER,
  stats_json TEXT CHECK(stats_json IS NULL OR json_valid(stats_json))
);

CREATE TABLE IF NOT EXISTS technology_details (
  entity_id INTEGER PRIMARY KEY REFERENCES entities(id) ON DELETE CASCADE,
  technology_type TEXT,
  unlock_method TEXT,
  fragment_count INTEGER,
  station_required TEXT,
  notes TEXT
);

-- Directed, typed world graph: biome adjacency, cave passages, prerequisites, etc.
CREATE TABLE IF NOT EXISTS entity_relations (
  id INTEGER PRIMARY KEY,
  from_entity_id INTEGER NOT NULL REFERENCES entities(id) ON DELETE CASCADE,
  relation_type TEXT NOT NULL,
  to_entity_id INTEGER NOT NULL REFERENCES entities(id) ON DELETE CASCADE,
  directionality TEXT NOT NULL DEFAULT 'directed'
    CHECK(directionality IN ('directed','undirected')),
  distance_m REAL,
  vertical_delta_m REAL,
  confidence TEXT NOT NULL DEFAULT 'unknown'
    CHECK(confidence IN ('confirmed','probable','unknown','version-dependent')),
  source_id INTEGER REFERENCES sources(id),
  notes TEXT,
  CHECK(from_entity_id <> to_entity_id),
  UNIQUE(from_entity_id,relation_type,to_entity_id)
);
CREATE INDEX IF NOT EXISTS idx_rel_from ON entity_relations(from_entity_id,relation_type);
CREATE INDEX IF NOT EXISTS idx_rel_to ON entity_relations(to_entity_id,relation_type);

-- Facts with independent provenance; useful when different values have different sources.
CREATE TABLE IF NOT EXISTS facts (
  id INTEGER PRIMARY KEY,
  entity_id INTEGER NOT NULL REFERENCES entities(id) ON DELETE CASCADE,
  fact_key TEXT NOT NULL,
  value_text TEXT,
  value_number REAL,
  unit TEXT,
  confidence TEXT NOT NULL DEFAULT 'unknown'
    CHECK(confidence IN ('confirmed','probable','unknown','version-dependent')),
  verified INTEGER NOT NULL DEFAULT 0 CHECK(verified IN (0,1)),
  source_id INTEGER REFERENCES sources(id),
  version_label TEXT,
  notes TEXT
);
CREATE INDEX IF NOT EXISTS idx_facts_entity_key ON facts(entity_id,fact_key);
CREATE INDEX IF NOT EXISTS idx_facts_source ON facts(source_id);

CREATE VIRTUAL TABLE IF NOT EXISTS search USING fts5(
  entity_id UNINDEXED, game_code UNINDEXED, entity_type UNINDEXED,
  name, aliases, body,
  tokenize='unicode61 remove_diacritics 2'
);

CREATE TRIGGER IF NOT EXISTS entities_search_ai AFTER INSERT ON entities BEGIN
 INSERT INTO search(entity_id,game_code,entity_type,name,aliases,body)
 VALUES(new.id,(SELECT code FROM games WHERE id=new.game_id),new.entity_type,
        new.canonical_name,COALESCE((SELECT group_concat(alias,' ') FROM aliases WHERE entity_id=new.id),''),
        COALESCE(new.name_en,'')||' '||COALESCE(new.short_description,'')||' '||COALESCE(new.description,''));
END;
CREATE TRIGGER IF NOT EXISTS entities_search_au AFTER UPDATE ON entities BEGIN
 DELETE FROM search WHERE entity_id=old.id;
 INSERT INTO search(entity_id,game_code,entity_type,name,aliases,body)
 VALUES(new.id,(SELECT code FROM games WHERE id=new.game_id),new.entity_type,
        new.canonical_name,COALESCE((SELECT group_concat(alias,' ') FROM aliases WHERE entity_id=new.id),''),
        COALESCE(new.name_en,'')||' '||COALESCE(new.short_description,'')||' '||COALESCE(new.description,''));
END;
CREATE TRIGGER IF NOT EXISTS entities_search_ad AFTER DELETE ON entities BEGIN
 DELETE FROM search WHERE entity_id=old.id;
END;
CREATE TRIGGER IF NOT EXISTS aliases_search_ai AFTER INSERT ON aliases BEGIN
 UPDATE search SET aliases=COALESCE(aliases,'')||' '||new.alias WHERE entity_id=new.entity_id;
END;
CREATE TRIGGER IF NOT EXISTS aliases_search_ad AFTER DELETE ON aliases BEGIN
 UPDATE search SET aliases=COALESCE((SELECT group_concat(alias,' ') FROM aliases WHERE entity_id=old.entity_id),'')
 WHERE entity_id=old.entity_id;
END;
CREATE TRIGGER IF NOT EXISTS aliases_search_au AFTER UPDATE ON aliases BEGIN
 UPDATE search SET aliases=COALESCE((SELECT group_concat(alias,' ') FROM aliases WHERE entity_id=new.entity_id),'')
 WHERE entity_id=new.entity_id;
END;

-- Keep search text useful when subtype facts are inserted/updated.
CREATE TRIGGER IF NOT EXISTS item_search_ai AFTER INSERT ON item_details BEGIN
 UPDATE search SET body=COALESCE(body,'')||' '||COALESCE(new.category,'')||' '||
   COALESCE(new.obtained_by,'')||' '||COALESCE(new.uses,'') WHERE entity_id=new.entity_id;
END;
CREATE TRIGGER IF NOT EXISTS creature_search_ai AFTER INSERT ON creature_details BEGIN
 UPDATE search SET body=COALESCE(body,'')||' '||COALESCE(new.behavior,'')||' '||
   COALESCE(new.diet,'')||' '||COALESCE(new.habitat_notes,'')||' '||
   COALESCE(new.defensive_methods,'') WHERE entity_id=new.entity_id;
END;
CREATE TRIGGER IF NOT EXISTS biome_search_ai AFTER INSERT ON biome_details BEGIN
 UPDATE search SET body=COALESCE(body,'')||' '||COALESCE(new.terrain,'')||' '||
   COALESCE(new.climate,'')||' '||COALESCE(new.hazards,'')||' '||
   COALESCE(new.resources,'') WHERE entity_id=new.entity_id;
END;
CREATE TRIGGER IF NOT EXISTS location_search_ai AFTER INSERT ON location_details BEGIN
 UPDATE search SET body=COALESCE(body,'')||' '||COALESCE(new.location_type,'')||' '||
   COALESCE(new.contents,'')||' '||COALESCE(new.access_notes,'') WHERE entity_id=new.entity_id;
END;

COMMIT;

-- Example: search and return only the top 5 matching entities.
-- SELECT e.id,g.code,e.entity_type,e.canonical_name,e.short_description,e.confidence,e.verified
-- FROM search s JOIN entities e ON e.id=CAST(s.entity_id AS INTEGER)
-- JOIN games g ON g.id=e.game_id
-- WHERE search MATCH 'циклоп OR cyclops' ORDER BY rank LIMIT 5;

-- Example: all craftable outputs that use Titanium.
-- SELECT out.canonical_name,ri.quantity
-- FROM recipe_ingredients ri
-- JOIN entities ing ON ing.id=ri.ingredient_entity_id
-- JOIN recipe_details rd ON rd.entity_id=ri.recipe_entity_id
-- JOIN entities out ON out.id=rd.output_entity_id
-- WHERE ing.canonical_name='Титан' AND ing.game_id=1;

-- Example: all unverified entities.
-- SELECT g.code,e.entity_type,e.canonical_name
-- FROM entities e JOIN games g ON g.id=e.game_id
-- WHERE e.verified=0 ORDER BY g.code,e.entity_type,e.canonical_name;

-- Example: biome neighbours (relation_type='adjacent_to').
-- SELECT e2.canonical_name,r.confidence,r.notes
-- FROM entity_relations r JOIN entities e2 ON e2.id=r.to_entity_id
-- WHERE r.from_entity_id=? AND r.relation_type='adjacent_to';

-- If importing old FTS data or repairing the index:
-- INSERT INTO search(search) VALUES('rebuild');
