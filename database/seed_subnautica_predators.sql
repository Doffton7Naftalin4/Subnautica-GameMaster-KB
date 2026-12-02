-- Seed: selected Subnautica predators (build-specific values; see source notes).
-- Safe to run more than once. Requires database/schema_v2.sql.
PRAGMA foreign_keys = ON;
BEGIN;

INSERT OR IGNORE INTO sources(url,title,publisher,source_type,game_id,version_label,reliability,notes)
SELECT 'https://www.subnauticadatabase.com/subnautica/creatures/reaper-leviathan/',
       'Reaper Leviathan — SN Database','SN Database','community',id,'Build 83031','medium',
       'Community reference compiling game data. Cross-check exact values against the target game build.'
FROM games WHERE code='SN';

INSERT OR IGNORE INTO sources(url,title,publisher,source_type,game_id,version_label,reliability,notes)
SELECT 'https://subnautica.fandom.com/wiki/Reaper_Leviathan',
       'Reaper Leviathan — Subnautica Wiki','Subnautica Wiki','wiki',id,NULL,'medium',
       'Behavior reference; community-maintained.'
FROM games WHERE code='SN';

INSERT OR IGNORE INTO sources(url,title,publisher,source_type,game_id,version_label,reliability,notes)
SELECT 'https://www.subnauticadatabase.com/subnautica/creatures/stalker/',
       'Stalker — SN Database','SN Database','community',id,'Build 83031','medium',
       'Reports 300 health and 20 bite damage; other community references report 30 damage. Damage remains disputed.'
FROM games WHERE code='SN';

INSERT OR IGNORE INTO sources(url,title,publisher,source_type,game_id,version_label,reliability,notes)
SELECT 'https://subnautica.fandom.com/wiki/Stalker',
       'Stalker — Subnautica Wiki','Subnautica Wiki','wiki',id,NULL,'medium',
       'Reports 300 health and 30 bite damage. Conflicts with SN Database damage value.'
FROM games WHERE code='SN';

INSERT OR IGNORE INTO sources(url,title,publisher,source_type,game_id,version_label,reliability,notes)
SELECT 'https://www.subnauticadatabase.com/subnautica/creatures/sand-shark/',
       'Sand Shark — SN Database','SN Database','community',id,'Build 83031','medium',
       'Community reference compiling game data.'
FROM games WHERE code='SN';

INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,description,confidence,verified)
SELECT id,'creature','Жнец','Reaper Leviathan','Крупный агрессивный левиафан-хищник.',
       'Охотится на игрока и некоторые транспортные средства; громкий рёв слышен на расстоянии. Перед атакой может кружить вокруг цели и заходить со спины. Не пытаться трактовать игровую проверку D20 как возможность победить его голыми руками.',
       'probable',0 FROM games WHERE code='SN';

INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,description,confidence,verified)
SELECT id,'creature','Сталкер','Stalker','Агрессивный хищник леса водорослей.',
       'Преследует игрока и мелкую фауну; проявляет интерес к металлическому лому и может уносить его. Его можно временно отвлечь кормлением. Встречается преимущественно в лесу водорослей, иногда в зоне крушения.',
       'probable',0 FROM games WHERE code='SN';

INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,description,confidence,verified)
SELECT id,'creature','Песчаная акула','Sand Shark','Хищник-засадчик песчаных биомов.',
       'Зарывается в песок и атакует добычу из засады. Обладает мощным ускорением, но хуже приспособлена к длительному преследованию и резким поворотам.',
       'probable',0 FROM games WHERE code='SN';

INSERT OR IGNORE INTO aliases(entity_id,alias,language,alias_type)
SELECT id,'Жнец-левиафан','ru','synonym' FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Жнец';
INSERT OR IGNORE INTO aliases(entity_id,alias,language,alias_type)
SELECT id,'Reaper','en','abbreviation' FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Жнец';
INSERT OR IGNORE INTO aliases(entity_id,alias,language,alias_type)
SELECT id,'Сталкер','ru','synonym' FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Сталкер';
INSERT OR IGNORE INTO aliases(entity_id,alias,language,alias_type)
SELECT id,'Sand Shark','en','translation' FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Песчаная акула';

INSERT OR IGNORE INTO creature_details(entity_id,behavior,aggression,health,damage,depth_min_m,depth_max_m,habitat_notes,defensive_methods,spawn_conditions)
SELECT id,'Активный хищник; преследует игрока и транспорт. Может кружить перед атакой.','aggressive',5000,80,NULL,NULL,
       'Crash Zone, Dunes, Mountains; конкретные точки и глубины зависят от карты/версии.',
       'Уходить из зоны обнаружения, использовать укрытие и манёвры; не вступать в ближний бой без подходящего средства.',
       'Фиксированные точки появления в указанной сборке; сверять карту конкретной версии.'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Жнец'
ON CONFLICT(entity_id) DO UPDATE SET behavior=excluded.behavior,aggression=excluded.aggression,
 health=excluded.health,damage=excluded.damage,habitat_notes=excluded.habitat_notes,
 defensive_methods=excluded.defensive_methods,spawn_conditions=excluded.spawn_conditions;

INSERT OR IGNORE INTO creature_details(entity_id,behavior,aggression,health,damage,habitat_notes,defensive_methods,spawn_conditions)
SELECT id,'Преследует игрока при приближении; интересуется металлическим ломом и может его уносить.','aggressive',300,NULL,
       'Преимущественно Kelp Forest, иногда Crash Zone; возможны заходы в соседние мелководные области при погоне.',
       'Держать дистанцию; можно временно отвлечь кормлением. Металлический лом может использоваться как отвлекающий объект.',
       'Дневная и ночная активность.'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Сталкер'
ON CONFLICT(entity_id) DO UPDATE SET behavior=excluded.behavior,aggression=excluded.aggression,
 health=excluded.health,habitat_notes=excluded.habitat_notes,defensive_methods=excluded.defensive_methods,
 spawn_conditions=excluded.spawn_conditions;

INSERT OR IGNORE INTO creature_details(entity_id,behavior,aggression,health,damage,habitat_notes,defensive_methods,spawn_conditions)
SELECT id,'Зарывается в песок и атакует из засады; может преследовать цель на коротком отрезке.','aggressive',250,30,
       'Grassy Plateaus, Crash Zone, Dunes. Может случайно заходить в соседние биомы при преследовании.',
       'Следить за облаками песка и звуками; менять направление движения, уходить к поверхности, в транспорт или укрытие.',
       'Дневная и ночная активность.'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Песчаная акула'
ON CONFLICT(entity_id) DO UPDATE SET behavior=excluded.behavior,aggression=excluded.aggression,
 health=excluded.health,damage=excluded.damage,habitat_notes=excluded.habitat_notes,
 defensive_methods=excluded.defensive_methods,spawn_conditions=excluded.spawn_conditions;

-- Entity-level provenance links.
INSERT OR IGNORE INTO entity_sources(entity_id,source_id,fact_key,quote_or_evidence,confidence,verified)
SELECT e.id,s.id,'general','Profile and behavior summary.','probable',0
FROM entities e JOIN sources s ON s.url='https://www.subnauticadatabase.com/subnautica/creatures/reaper-leviathan/'
WHERE e.canonical_name='Жнец' AND e.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO entity_sources(entity_id,source_id,fact_key,quote_or_evidence,confidence,verified)
SELECT e.id,s.id,'behavior','Circles prey and may attack from behind; loud echoing roar.','probable',0
FROM entities e JOIN sources s ON s.url='https://subnautica.fandom.com/wiki/Reaper_Leviathan'
WHERE e.canonical_name='Жнец' AND e.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO entity_sources(entity_id,source_id,fact_key,quote_or_evidence,confidence,verified)
SELECT e.id,s.id,'general','Profile and PDA-derived description.','probable',0
FROM entities e JOIN sources s ON s.url='https://www.subnauticadatabase.com/subnautica/creatures/stalker/'
WHERE e.canonical_name='Сталкер' AND e.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO entity_sources(entity_id,source_id,fact_key,quote_or_evidence,confidence,verified)
SELECT e.id,s.id,'general','Behavior and habitat; source reports 300 health and 30 bite damage.','probable',0
FROM entities e JOIN sources s ON s.url='https://subnautica.fandom.com/wiki/Stalker'
WHERE e.canonical_name='Сталкер' AND e.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO entity_sources(entity_id,source_id,fact_key,quote_or_evidence,confidence,verified)
SELECT e.id,s.id,'general','Profile and PDA-derived description.','probable',0
FROM entities e JOIN sources s ON s.url='https://www.subnauticadatabase.com/subnautica/creatures/sand-shark/'
WHERE e.canonical_name='Песчаная акула' AND e.game_id=(SELECT id FROM games WHERE code='SN');

-- Numeric facts with source provenance. Stalker bite damage is intentionally recorded as disputed.
INSERT INTO facts(entity_id,fact_key,value_number,unit,confidence,verified,source_id,version_label,notes)
SELECT e.id,'health',5000,'HP','probable',0,s.id,'Build 83031','Community-extracted value; verify against target build.'
FROM entities e JOIN sources s ON s.url='https://www.subnauticadatabase.com/subnautica/creatures/reaper-leviathan/'
WHERE e.canonical_name='Жнец' AND e.game_id=(SELECT id FROM games WHERE code='SN')
AND NOT EXISTS(SELECT 1 FROM facts f WHERE f.entity_id=e.id AND f.fact_key='health' AND f.source_id=s.id);
INSERT INTO facts(entity_id,fact_key,value_number,unit,confidence,verified,source_id,version_label,notes)
SELECT e.id,'bite_damage',80,'HP','probable',0,s.id,'Build 83031','Base bite damage; community-extracted value.'
FROM entities e JOIN sources s ON s.url='https://www.subnauticadatabase.com/subnautica/creatures/reaper-leviathan/'
WHERE e.canonical_name='Жнец' AND e.game_id=(SELECT id FROM games WHERE code='SN')
AND NOT EXISTS(SELECT 1 FROM facts f WHERE f.entity_id=e.id AND f.fact_key='bite_damage' AND f.source_id=s.id);
INSERT INTO facts(entity_id,fact_key,value_number,unit,confidence,verified,source_id,version_label,notes)
SELECT e.id,'health',300,'HP','probable',0,s.id,'Build 83031','Reported consistently by community references.'
FROM entities e JOIN sources s ON s.url='https://www.subnauticadatabase.com/subnautica/creatures/stalker/'
WHERE e.canonical_name='Сталкер' AND e.game_id=(SELECT id FROM games WHERE code='SN')
AND NOT EXISTS(SELECT 1 FROM facts f WHERE f.entity_id=e.id AND f.fact_key='health' AND f.source_id=s.id);
INSERT INTO facts(entity_id,fact_key,value_number,unit,confidence,verified,source_id,version_label,notes)
SELECT e.id,'bite_damage',20,'HP','unknown',0,s.id,'Build 83031','Conflicting report: another community wiki reports 30 HP. Do not use as a settled value.'
FROM entities e JOIN sources s ON s.url='https://www.subnauticadatabase.com/subnautica/creatures/stalker/'
WHERE e.canonical_name='Сталкер' AND e.game_id=(SELECT id FROM games WHERE code='SN')
AND NOT EXISTS(SELECT 1 FROM facts f WHERE f.entity_id=e.id AND f.fact_key='bite_damage' AND f.source_id=s.id);
INSERT INTO facts(entity_id,fact_key,value_number,unit,confidence,verified,source_id,version_label,notes)
SELECT e.id,'bite_damage',30,'HP','unknown',0,s.id,NULL,'Conflicting report: SN Database reports 20 HP. Resolve by checking target game build.'
FROM entities e JOIN sources s ON s.url='https://subnautica.fandom.com/wiki/Stalker'
WHERE e.canonical_name='Сталкер' AND e.game_id=(SELECT id FROM games WHERE code='SN')
AND NOT EXISTS(SELECT 1 FROM facts f WHERE f.entity_id=e.id AND f.fact_key='bite_damage' AND f.source_id=s.id);
INSERT INTO facts(entity_id,fact_key,value_number,unit,confidence,verified,source_id,version_label,notes)
SELECT e.id,'health',250,'HP','probable',0,s.id,'Build 83031','Community-extracted value.'
FROM entities e JOIN sources s ON s.url='https://www.subnauticadatabase.com/subnautica/creatures/sand-shark/'
WHERE e.canonical_name='Песчаная акула' AND e.game_id=(SELECT id FROM games WHERE code='SN')
AND NOT EXISTS(SELECT 1 FROM facts f WHERE f.entity_id=e.id AND f.fact_key='health' AND f.source_id=s.id);
INSERT INTO facts(entity_id,fact_key,value_number,unit,confidence,verified,source_id,version_label,notes)
SELECT e.id,'bite_damage',30,'HP','probable',0,s.id,'Build 83031','Community-extracted value.'
FROM entities e JOIN sources s ON s.url='https://www.subnauticadatabase.com/subnautica/creatures/sand-shark/'
WHERE e.canonical_name='Песчаная акула' AND e.game_id=(SELECT id FROM games WHERE code='SN')
AND NOT EXISTS(SELECT 1 FROM facts f WHERE f.entity_id=e.id AND f.fact_key='bite_damage' AND f.source_id=s.id);

COMMIT;
