# Индекс геометрии биомов и подземных областей

Этот индекс собирает машиночитаемые и методические данные по всем трём играм. Всегда читай поля `geometry_status`, `confidence`, `source` и `version`: приблизительный прямоугольник не равен точному контуру.

## Общие инструменты

- JSON-схема: [../Schemas/biome_geometry.schema.json](../Schemas/biome_geometry.schema.json)
- Анализатор растровой карты: [../tools/extract_biome_raster.py](../Tools/biome_raster_analyzer.py)
- Инструкция: [../tools/README_BIOME_RASTER.md](../Tools/README_BIOME_RASTER_ANALYZER.md)

## Subnautica

- [Площади биомов](Subnautica/BIOME_SIZES.json)
- [Габариты и ограничения](Subnautica/BIOME_EXTENTS.json)
- [Вертикальные профили глубины](Subnautica/BIOME_VERTICAL_PROFILE.json)
- [Соседство биомов](Subnautica/BIOME_ADJACENCY.json)
- [Входы в пещеры — 59 именованных координат](Subnautica/CAVE_ENTRANCES.json)
- [Пещерные входы — 271 terrain-decoded openings, агрегат](Subnautica/CAVE_ENTRANCES_TERRAIN_DECODE.json)
- [Граф подземных систем](Subnautica/CAVE_NETWORK.json)
- [Метод извлечения границ](Subnautica/BIOME_BOUNDARY_EXTRACTION.md)
- [Система координат](Subnautica/COORDINATE_REFERENCE.md)

## Below Zero

- [Площади биомов и raster-классов](Below_Zero/BIOME_SIZES.json)
- [Габариты](Below_Zero/BIOME_EXTENTS.json)
- [Вертикальные профили и baked slots](Below_Zero/BIOME_VERTICAL_PROFILE.json)
- [Полный реестр 23 raster-классов](Below_Zero/BIOME_MAP_CLASSES.json)
- [Граф соседства — ожидает raster extraction](Below_Zero/BIOME_ADJACENCY.json)
- [Граф пещер и опубликованные координаты входов/переходов](Below_Zero/CAVE_NETWORK.json)
- [Реестр слоя пещер — 76 маркеров](Below_Zero/CAVE_ENTRANCES.json)
- [Инвентаризация 76 cave entrance markers](Below_Zero/CAVE_ENTRANCES.json)
- [Метод извлечения границ](Below_Zero/BIOME_BOUNDARY_EXTRACTION.md)
- [Система координат](Below_Zero/COORDINATE_REFERENCE.md)

## Subnautica 2

- [Площади биомов](Subnautica_2/BIOME_SIZES.json)
- [Габариты ранних областей](Subnautica_2/BIOME_EXTENTS.json)
- [Соседство и высоты](Subnautica_2/BIOME_ADJACENCY_AND_ELEVATION.md)
- [Текущая структура Tar Delta](Subnautica_2/TAR_DELTA_LAYOUT.json)
- [Пещерные/подземные узлы Tar Delta](Subnautica_2/CAVE_NETWORK.json)
- [Метод измерения актуальных границ](Subnautica_2/BIOME_BOUNDARY_EXTRACTION.md)
- [Система координат](Subnautica_2/COORDINATE_REFERENCE.md)

## Что ещё не завершено

1. Получить исходные biome raster + mapping CSV соответствующих сборок Subnautica и Below Zero, затем выполнить анализатор и сохранить точные grid bounding boxes, компоненты и длины общих границ.
2. Получить/декодировать terrain octrees и 3D baked-slot data для полных 3D контуров пещер и входов.
3. Извлечь все 271 индивидуальный cave opening Subnautica с координатами, размерами отверстий и глубиной.
4. Извлечь координаты всех 76 входов Below Zero из слоя карты; сейчас доступны 28 координатных записей.
5. Провести пост-Tar-Trek съёмку пяти биомов Tar Delta в Subnautica 2 и заменить предварительные словесные сектора на актуальные координаты и полигоны.

## Правило для локальной нейросети

Если точное значение неизвестно, отвечать «неизвестно» и указывать, какие данные отсутствуют. Не выводить площадь из bounding box, не выводить длину/ширину из площади, не путать Y и глубину, не считать визуальную близость доказательством общей границы.

## Единый план и качество

- [План завершения геометрии](MAP_GEOMETRY_COMPLETION_PLAN.md)
- [Правила качества и достоверности](DATA_QUALITY_RULES.md)
- [Калибровка координатной сетки](../tools/calibrate_biome_transform.py)
- [Инструкция по извлечению растра](../tools/README_BIOME_RASTER.md)
