# Subnautica — соседство биомов и высотные уровни

## Система координат и высоты
В игровых координатах Subnautica используется вертикальная координата Y: поверхность моря примерно Y=0; под водой Y отрицательный; над водой Y положительный. Для удобства глубина дна ниже записана положительным числом в метрах. Диапазон глубин дна биома — не то же самое, что высота грунта в каждой точке.

Внешние карты используют немного разные методы измерения: диапазон появления объектов, диапазон дна, либо весь диапазон геометрии. Поэтому в таблице указывается источник диапазона, а значения нельзя смешивать в одну статистику.

## Соседство основных биомов
Направления приведены только там, где их можно уверенно прочитать из описания карты; «соприкасается» означает границу или непосредственный переход, а не просто близость.

| Биом | Соседние биомы / границы | Высотный диапазон дна |
|---|---|---:|
| Safe Shallows | Kelp Forest, Grassy Plateaus, Mushroom Forest (локально), Crash Zone/Crater edge на внешних участках | 12–78 м (типичное дно, SN Database); карта биомов 0–80 м |
| Kelp Forest | Safe Shallows, Grassy Plateaus, Mushroom Forest, Crag Field и другие внешние зоны в зависимости от сектора | 33–137 м (типичное дно) |
| Grassy Plateaus | Safe Shallows, Kelp Forest, Sparse Reef, Mushroom Forest, Dunes, Blood Kelp Trench/другие глубокие края в отдельных секторах | 68–194 м (типичное дно) |
| Northwestern Mushroom Forest | Kelp Forest, Grassy Plateaus, Blood Kelp/Underwater Islands в северо-западном секторе | 50–230 м (карта биомов) |
| Northeastern Mushroom Forest | Mountains, Bulb Zone, Crash Zone и соседние северо-восточные области | 75–250 м (карта биомов) |
| Bulb Zone | Northeastern Mushroom Forest, Crash Zone, Mountains, Crater Edge | 140–540 м (карта биомов) |
| Crash Zone | Mountains/Bulb Zone на северных границах, Crag Field и Crash Zone Mesas на южных участках, Crater Edge снаружи | 36–512 м (типичное дно) |
| Crash Zone Mesas | Южная часть Crash Zone, Crag Field и Dunes на соседних участках | 150–330 м (карта биомов) |
| Dunes | Grassy Plateaus, Sparse Reef, Blood Kelp/Grand Reef и Crater Edge в разных секторах | 220–458 м (типичное дно); карта биомов 65–530 м |
| Grand Reef | Sparse Reef, Sea Treader's Path, Crag Field и глубокие переходы к Deep Grand Reef | 224–484 м (типичное дно); карта биомов 90–620 м |
| Sparse Reef | Safe Shallows/Grassy Plateaus на мелких краях, Dunes, Grand Reef и Blood Kelp Trench | 59–281 м (типичное дно) |
| Sea Treader's Path | Grand Reef, Sparse Reef и Dunes/Crag Field по краям маршрута | 192–445 м (типичное дно) |
| Mountains | Northeastern Mushroom Forest, Bulb Zone, Crash Zone, Underwater Islands и Crater Edge | 28–540 м (типичное дно) |
| Underwater Islands | Mountains, Northern Blood Kelp Zone, Mushroom Forest/прочие северные глубокие зоны | 69–507 м (типичное дно) |
| Northern Blood Kelp Zone | Northwestern Mushroom Forest, Underwater Islands, Mountains, Dunes | 170–620 м (карта биомов) |
| Blood Kelp Trench | Grassy Plateaus/Sparse Reef у верхних краёв; глубокие переходы к Grand Reef и Lost River через отдельные входы | 100–675 м (карта биомов) |
| Crag Field | Grand Reef, Crash Zone, Kelp Forest; Crater Edge к югу, двигатели Aurora к северу | 155–441 м (типичное дно) |
| Deep Grand Reef | Под/у глубокого края Grand Reef; связь с пещерными областями | 426–576 м (типичное дно) |
| Lost River | Входы из Blood Kelp, Grand Reef, Mountains и Bulb Zone/прочих глубинных областей; далее Inactive Lava Zone | 587–938 м (типичное дно); интерактивная карта 525–1065 м |
| Inactive Lava Zone | Lost River сверху; Lava Lakes глубже | 1038–1306 м (типичное дно) |
| Lava Lakes | Inactive Lava Zone выше; Primary Containment Facility как внутренняя структура | 1332–1464 м (типичное дно) |

## Вертикальные уровни мира
| Уровень | Примерный диапазон | Примеры |
|---|---:|---|
| Надводный | Y > 0 | Floating Island, Mountain Island |
| Поверхностный шельф | 0–100 м | Safe Shallows, мелкие края Kelp Forest |
| Средняя глубина | 100–300 м | Grassy Plateaus, Mushroom Forest, Sparse Reef, Jellyshroom Cave |
| Глубокие биомы | 300–600 м | Bulb Zone, Dunes, Grand Reef, Blood Kelp, Underwater Islands |
| Глубокие пещеры | 500–1000 м | Lost River, Deep Grand Reef |
| Лавовый уровень | 960–1470 м | Inactive Lava Zone, Lava Lakes |
| Внутренние сооружения | глубже основного дна | Primary Containment Facility; глубину комплекса хранить отдельно от биома |

## Пещеры и вертикальные связи
Пещера не является «соседним биомом» автоматически. Для неё фиксируется связь вида: входной биом → вход → сегмент пещеры → выход → следующий биом. Например, Lost River соединена с поверхностными глубокими биомами несколькими отдельными входами, а не одной общей границей.

## Точность и ограничения
- Диапазон дна — это диапазон значений, не высота всего объёма воды биома.
- Перечень соседей для крупных биомов может отличаться по сектору карты; отдельные части одного биома имеют разные границы.
- Стороны света нельзя автоматически переносить на все фрагменты разорванных биомов.
- Для точной карты контактов нужны полигоны границ/координаты; пока список соседей — топологический справочник, не пиксельная GIS-карта.

Источники:
- https://www.subnauticadatabase.com/subnautica/biomes/
- https://subnauticainteractivemap.com/biomes/
- https://subnauticainteractivemap.com/map/
- https://www.subnauticadatabase.com/subnautica/map/


## Площадь биомов (горизонтальная проекция)

Значения ниже — площадь на карте в км², а не длина × ширина и не объём воды. Это оценки по данным карт/игровых данных сообщества. Для разорванных биомов площадь может быть суммой отдельных участков. Неизвестное значение не заменять нулём.

| Биом | Площадь |
|---|---:|
| Safe Shallows | 0,37 км² |
| Mountains | 1,18 км² |
| Kelp Forest | 0,52 км² |
| Crash Zone | 2,19 км² |
| Sparse Reef | 0,31 км² |
| Grassy Plateaus | 0,74 км² |
| Underwater Islands | 0,37 км² |
| Mushroom Forest (оба участка вместе) | 0,68 км² |
| Crag Field | 0,54 км² |
| Bulb Zone | 0,60 км² |
| Sea Treader Path | 0,42 км² |
| Blood Kelp Zone (северный и южный участки вместе) | 0,69 км² |
| Dunes | 1,29 км² |
| Grand Reef | 1,13 км² |
| Crater Edge / Void (область карты) | 5,75 км² |
| Jellyshroom Caves (площадь пола) | 0,20 км² |
| Lost River (площадь пола) | 1,11 км² |
| Inactive Lava Zone (площадь пола) | 0,77 км² |
| Lava Lakes (площадь пола) | 0,49 км² |

Для Aurora, Floating Islands, Deep Grand Reef, Deep Sparse Reef и Primary Containment Facility отдельная сопоставимая площадь в используемом источнике не опубликована; поле оставлено неизвестным. Подробные машинные записи: [BIOME_SIZES.json](BIOME_SIZES.json).

Источник площадей: https://www.subnauticadatabase.com/subnautica/biomes/ и https://wikily.gg/subnautica/biomes/ (проверено 2026-12-02).

## Габариты и координатная система

- Размер основной карты по извлечённой сетке рельефа: 1024 × 1024 ячейки по 4 м, то есть около 4096 × 4096 м по квадратной рамке данных. Игровая область дна не заполняет всю рамку; Void/Crater Edge нельзя принимать за полезную игровую сушу.
- Игровые координаты: X — восток/запад, Y — высота (под водой отрицательная), Z — север/юг.
- Для большинства биомов опубликована площадь, но не прямоугольник координатных границ. Поэтому в `BIOME_EXTENTS.json` дан эквивалент стороны квадрата той же площади. Это НЕ реальная длина или ширина биома.
- Фактические длина, ширина и min/max X/Z остаются null до трассировки контуров карты. Биомы неправильной формы и могут состоять из нескольких отдельных частей.

Машинные данные: [BIOME_SIZES.json](BIOME_SIZES.json), [BIOME_EXTENTS.json](BIOME_EXTENTS.json).

Источники:
- https://blog.rocketsoup.net/2024/07/16/subnautica-maps/ — извлечение biomeMap.bin: 1024×1024, 4 м на ячейку.
- https://wikily.gg/subnautica/biomes/ — площади биомов и пещерных полов.
- https://subnauticainteractivemap.com/ — контуры 37 биомов, включая подземные inset-карты.


## Машинный граф соседства и входы в подземные области

- [BIOME_ADJACENCY.json](BIOME_ADJACENCY.json) содержит 37 узлов и списки соседних областей из индивидуальных страниц карты. Типы связи разделены: соседство на карте, доступ в пещеру, глубокий маршрут, граница внешнего Void.
- Списки соседей справочника не являются доказательством общей границы на уровне пикселей. Длина общей границы и координаты перехода оставлены неизвестными до анализа растровой маски.
- [CAVE_ENTRANCES.json](CAVE_ENTRANCES.json) содержит 63 точки: 59 опубликованных точек из каталога пещер/проёмов и 4 отдельные Jellyshroom Cave входа, указанные как landmarks.
- [CAVE_NETWORK.json](CAVE_NETWORK.json) описывает основные системы: Jellyshroom Cave, Lost River, Deep Grand Reef, Inactive Lava Zone, Lava Lakes, Sea Treader's Tunnel и соединение Bulb Zone Caves с Mushroom Forest Caves.
- [tools/README_BIOME_RASTER.md](../../tools/README_BIOME_RASTER.md) объясняет вычисление точной площади, периметра, компонент и смежности из исходной карты.
