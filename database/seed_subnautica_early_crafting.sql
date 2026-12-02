-- Early survival crafting seed for original Subnautica (SN), schema v2.
-- Idempotent: safe to apply repeatedly. Run after database/schema_v2.sql.
PRAGMA foreign_keys=ON;
BEGIN;

INSERT OR IGNORE INTO sources(url,title,publisher,source_type,game_id,version_label,reliability,notes)
SELECT 'https://subnautica.fandom.com/wiki/Module%3ARecipe/SN',
       'Recipe module — Subnautica','Subnautica Wiki','wiki',id,NULL,'medium',
       'Structured recipe reference for the original game. Community-maintained; verify against target build.'
FROM games WHERE code='SN';

INSERT OR IGNORE INTO sources(url,title,publisher,source_type,game_id,reliability,notes)
SELECT 'https://subnautica.fandom.com/wiki/Getting_Started',
       'Getting Started — Subnautica','Subnautica Wiki','wiki',id,'medium',
       'Early-game progression and basic survival equipment overview.'
FROM games WHERE code='SN';

INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,description,confidence,verified)
SELECT g.id,v.entity_type,v.ru,v.en,v.short,v.description,'probable',0
FROM games g JOIN (SELECT 'resource' entity_type,'Титан' ru,'Titanium' en,'Основной строительный металл.' short,'Получается из известняка и металлического лома; используется во множестве базовых рецептов.' description
UNION ALL SELECT 'resource','Медная руда','Copper Ore','Сырьё для электроники.','Добывается из известняковых обломков; используется для изготовления батарей и медного провода.'
UNION ALL SELECT 'resource','Кислотный гриб','Acid Mushroom','Фиолетовый гриб для батарей.','Подбирается вручную; при разрезании ножом выделяет кислоту и может повредить игрока и объекты.'
UNION ALL SELECT 'resource','Семена лианы','Creepvine Seed Cluster','Жёлтые семенные гроздья лианы.','Собираются с лиан в Лесу водорослей; перерабатываются в силиконовую резину и смазку.'
UNION ALL SELECT 'item','Силиконовая резина','Silicone Rubber','Эластичный материал из семян лианы.','Изготавливается в Изготовителе из одной грозди семян; выход — две единицы.'
UNION ALL SELECT 'resource','Стекло','Glass','Стекло из кварца.','Базовый материал, изготовляемый из двух единиц кварца.'
UNION ALL SELECT 'item','Батарея','Battery','Источник энергии для инструментов.','Изготавливается из двух кислотных грибов и одной медной руды; расходуется при работе совместимых инструментов.')
) v ON 1=1
WHERE g.code='SN';

INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,description,confidence,verified)
SELECT id,'item','Сканер','Scanner','Инструмент для сканирования объектов и фрагментов.','Сканирует фрагменты технологий, флору, фауну и объекты; добавляет сведения в КПК. Требует заряженную батарею.', 'probable',0 FROM games WHERE code='SN';
INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,description,confidence,verified)
SELECT id,'item','Нож выживания','Survival Knife','Базовый режущий и защитный инструмент.','Используется для сбора образцов некоторых растений и кораллов; может наносить ограниченный урон существам.', 'probable',0 FROM games WHERE code='SN';
INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,description,confidence,verified)
SELECT id,'item','Фонарик','Flashlight','Переносной источник света.','Работает от батареи; освещает пространство перед игроком.', 'probable',0 FROM games WHERE code='SN';
INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,description,confidence,verified)
SELECT id,'item','Стандартный баллон кислорода','Standard O₂ Tank','Снаряжение для увеличения запаса кислорода.','Добавляет 30 единиц кислорода к базовому запасу; должен быть надет в слот баллона. Новый баллон изготавливается пустым и заполняется при нахождении в атмосфере.', 'probable',0 FROM games WHERE code='SN';
INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,description,confidence,verified)
SELECT id,'item','Ласты','Fins','Снаряжение для ускорения плавания.','Надеваются в соответствующий слот снаряжения и увеличивают скорость плавания.', 'probable',0 FROM games WHERE code='SN';

-- Craftable recipe entities.
INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,confidence,verified)
SELECT id,'recipe','Рецепт: силиконовая резина','Recipe: Silicone Rubber','Одна гроздь семян даёт две единицы резины.','probable',0 FROM games WHERE code='SN';
INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,confidence,verified)
SELECT id,'recipe','Рецепт: стекло','Recipe: Glass','Два кварца дают одно стекло.','probable',0 FROM games WHERE code='SN';
INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,confidence,verified)
SELECT id,'recipe','Рецепт: батарея','Recipe: Battery','Два кислотных гриба и медная руда.','probable',0 FROM games WHERE code='SN';
INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,confidence,verified)
SELECT id,'recipe','Рецепт: сканер','Recipe: Scanner','Батарея и титан.','probable',0 FROM games WHERE code='SN';
INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,confidence,verified)
SELECT id,'recipe','Рецепт: нож выживания','Recipe: Survival Knife','Титан и силиконовая резина.','probable',0 FROM games WHERE code='SN';
INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,confidence,verified)
SELECT id,'recipe','Рецепт: фонарик','Recipe: Flashlight','Батарея и стекло.','probable',0 FROM games WHERE code='SN';
INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,confidence,verified)
SELECT id,'recipe','Рецепт: стандартный баллон кислорода','Recipe: Standard O₂ Tank','Две единицы титана и стекло.','probable',0 FROM games WHERE code='SN';
INSERT OR IGNORE INTO entities(game_id,entity_type,canonical_name,name_en,short_description,confidence,verified)
SELECT id,'recipe','Рецепт: ласты','Recipe: Fins','Две единицы силиконовой резины.','probable',0 FROM games WHERE code='SN';

-- Item properties.
INSERT OR IGNORE INTO item_details(entity_id,category,obtained_by,uses)
SELECT id,'resource','Сбор на морском дне','Изготовление стекла'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Кварц';
INSERT OR IGNORE INTO item_details(entity_id,category,charge_behavior,obtained_by,uses)
SELECT id,'resource',NULL,'Известняковые обломки; металлический лом','Изготовление инструментов, оборудования и построек'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Титан';
INSERT OR IGNORE INTO item_details(entity_id,category,charge_behavior,obtained_by,uses)
SELECT id,'resource',NULL,'Известняковые обломки','Изготовление батарей и медного провода'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Медная руда';
INSERT OR IGNORE INTO item_details(entity_id,category,charge_behavior,obtained_by,uses)
SELECT id,'resource',NULL,'Сбор вручную в мелководных областях','Изготовление батарей'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Кислотный гриб';
INSERT OR IGNORE INTO item_details(entity_id,category,charge_behavior,obtained_by,uses)
SELECT id,'resource',NULL,'Сбор с лиан в Лесу водорослей','Силиконовая резина, смазка'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Семена лианы';
INSERT OR IGNORE INTO item_details(entity_id,category,obtained_by,uses)
SELECT id,'material','Изготовитель','Изготовление инструментов и снаряжения'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Силиконовая резина';
INSERT OR IGNORE INTO item_details(entity_id,category,obtained_by,uses)
SELECT id,'material','Изготовитель из кварца','Стеклянные компоненты и оборудование'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Стекло';
INSERT OR IGNORE INTO item_details(entity_id,category,charge_behavior,energy_capacity,obtained_by,uses)
SELECT id,'electronics','Rechargeable battery; tools drain charge during use',100,'Изготовитель','Питание совместимых инструментов'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Батарея';
INSERT OR IGNORE INTO item_details(entity_id,category,charge_behavior,obtained_by,uses)
SELECT id,'tool','Powered by replaceable battery','Изготовитель; начальный чертёж','Сканирование фрагментов, живых организмов и объектов'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Сканер';
INSERT OR IGNORE INTO item_details(entity_id,category,charge_behavior,obtained_by,uses)
SELECT id,'tool','No energy required','Изготовитель; начальный чертёж','Сбор образцов, разрезание некоторых растений, самооборона'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Нож выживания';
INSERT OR IGNORE INTO item_details(entity_id,category,charge_behavior,obtained_by,uses)
SELECT id,'tool','Powered by replaceable battery','Изготовитель; начальный чертёж','Освещение'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Фонарик';
INSERT OR IGNORE INTO item_details(entity_id,category,equipment_slot,obtained_by,uses,extra_json)
SELECT id,'equipment','O₂ tank','Изготовитель; начальный чертёж','Увеличение запаса кислорода','{"oxygen_bonus":30,"total_oxygen_with_base":75,"starts_empty":true}'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Стандартный баллон кислорода';
INSERT OR IGNORE INTO item_details(entity_id,category,equipment_slot,obtained_by,uses)
SELECT id,'equipment','Feet','Изготовитель; начальный чертёж','Увеличение скорости плавания'
FROM entities WHERE game_id=(SELECT id FROM games WHERE code='SN') AND canonical_name='Ласты';

-- Recipe details.
INSERT OR IGNORE INTO recipe_details(entity_id,output_entity_id,output_qty,crafting_station,unlock_condition)
SELECT r.id,o.id,1,'Изготовитель','Начальный базовый рецепт'
FROM entities r,entities o WHERE r.canonical_name='Рецепт: стекло' AND o.canonical_name='Стекло' AND r.game_id=o.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO recipe_details(entity_id,output_entity_id,output_qty,crafting_station,unlock_condition,notes)
SELECT r.id,o.id,2,'Изготовитель','Начальный базовый рецепт','Одна гроздь семян лианы даёт две силиконовые резины.'
FROM entities r,entities o WHERE r.canonical_name='Рецепт: силиконовая резина' AND o.canonical_name='Силиконовая резина' AND r.game_id=o.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO recipe_details(entity_id,output_entity_id,output_qty,crafting_station,unlock_condition)
SELECT r.id,o.id,1,'Изготовитель','Начальный базовый рецепт'
FROM entities r,entities o WHERE r.canonical_name='Рецепт: батарея' AND o.canonical_name='Батарея' AND r.game_id=o.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO recipe_details(entity_id,output_entity_id,output_qty,crafting_station,unlock_condition)
SELECT r.id,o.id,1,'Изготовитель','Начальный базовый рецепт'
FROM entities r,entities o WHERE r.canonical_name='Рецепт: сканер' AND o.canonical_name='Сканер' AND r.game_id=o.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO recipe_details(entity_id,output_entity_id,output_qty,crafting_station,unlock_condition)
SELECT r.id,o.id,1,'Изготовитель','Начальный базовый рецепт'
FROM entities r,entities o WHERE r.canonical_name='Рецепт: нож выживания' AND o.canonical_name='Нож выживания' AND r.game_id=o.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO recipe_details(entity_id,output_entity_id,output_qty,crafting_station,unlock_condition)
SELECT r.id,o.id,1,'Изготовитель','Начальный базовый рецепт'
FROM entities r,entities o WHERE r.canonical_name='Рецепт: фонарик' AND o.canonical_name='Фонарик' AND r.game_id=o.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO recipe_details(entity_id,output_entity_id,output_qty,crafting_station,unlock_condition,notes)
SELECT r.id,o.id,1,'Изготовитель','Начальный базовый рецепт','Новый баллон создаётся пустым; его нужно надеть в атмосфере для заполнения.'
FROM entities r,entities o WHERE r.canonical_name='Рецепт: стандартный баллон кислорода' AND o.canonical_name='Стандартный баллон кислорода' AND r.game_id=o.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO recipe_details(entity_id,output_entity_id,output_qty,crafting_station,unlock_condition)
SELECT r.id,o.id,1,'Изготовитель','Начальный базовый рецепт'
FROM entities r,entities o WHERE r.canonical_name='Рецепт: ласты' AND o.canonical_name='Ласты' AND r.game_id=o.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');

-- Ingredient links.
INSERT OR IGNORE INTO recipe_ingredients(recipe_entity_id,ingredient_entity_id,quantity)
SELECT r.id,i.id,2 FROM entities r,entities i WHERE r.canonical_name='Рецепт: стекло' AND i.canonical_name='Кварц' AND r.game_id=i.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO recipe_ingredients(recipe_entity_id,ingredient_entity_id,quantity)
SELECT r.id,i.id,1 FROM entities r,entities i WHERE r.canonical_name='Рецепт: силиконовая резина' AND i.canonical_name='Семена лианы' AND r.game_id=i.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO recipe_ingredients(recipe_entity_id,ingredient_entity_id,quantity)
SELECT r.id,i.id,2 FROM entities r,entities i WHERE r.canonical_name='Рецепт: батарея' AND i.canonical_name='Кислотный гриб' AND r.game_id=i.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO recipe_ingredients(recipe_entity_id,ingredient_entity_id,quantity)
SELECT r.id,i.id,1 FROM entities r,entities i WHERE r.canonical_name='Рецепт: батарея' AND i.canonical_name='Медная руда' AND r.game_id=i.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO recipe_ingredients(recipe_entity_id,ingredient_entity_id,quantity)
SELECT r.id,i.id,1 FROM entities r,entities i WHERE r.canonical_name='Рецепт: сканер' AND i.canonical_name IN ('Батарея','Титан') AND r.game_id=i.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO recipe_ingredients(recipe_entity_id,ingredient_entity_id,quantity)
SELECT r.id,i.id,1 FROM entities r,entities i WHERE r.canonical_name='Рецепт: нож выживания' AND i.canonical_name IN ('Титан','Силиконовая резина') AND r.game_id=i.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO recipe_ingredients(recipe_entity_id,ingredient_entity_id,quantity)
SELECT r.id,i.id,1 FROM entities r,entities i WHERE r.canonical_name='Рецепт: фонарик' AND i.canonical_name IN ('Батарея','Стекло') AND r.game_id=i.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO recipe_ingredients(recipe_entity_id,ingredient_entity_id,quantity)
SELECT r.id,i.id,CASE WHEN i.canonical_name='Титан' THEN 2 ELSE 1 END
FROM entities r,entities i WHERE r.canonical_name='Рецепт: стандартный баллон кислорода' AND i.canonical_name IN ('Титан','Стекло') AND r.game_id=i.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');
INSERT OR IGNORE INTO recipe_ingredients(recipe_entity_id,ingredient_entity_id,quantity)
SELECT r.id,i.id,2 FROM entities r,entities i WHERE r.canonical_name='Рецепт: ласты' AND i.canonical_name='Силиконовая резина' AND r.game_id=i.game_id AND r.game_id=(SELECT id FROM games WHERE code='SN');

-- Provenance links: all entries cite the structured recipe module and early-game guide.
INSERT OR IGNORE INTO entity_sources(entity_id,source_id,fact_key,quote_or_evidence,confidence,verified)
SELECT e.id,s.id,'recipe_or_profile','Recipe data or early-game item behavior summarized from the cited page.','probable',0
FROM entities e JOIN sources s ON s.url IN ('https://subnautica.fandom.com/wiki/Module%3ARecipe/SN','https://subnautica.fandom.com/wiki/Getting_Started')
WHERE e.game_id=(SELECT id FROM games WHERE code='SN')
AND (e.canonical_name IN ('Титан','Медная руда','Кислотный гриб','Семена лианы','Силиконовая резина','Кварц','Стекло','Батарея','Сканер','Нож выживания','Фонарик','Стандартный баллон кислорода','Ласты')
OR e.entity_type='recipe');

COMMIT;
