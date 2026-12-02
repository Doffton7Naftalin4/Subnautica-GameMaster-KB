# Below Zero — соседство биомов и высотные уровни

## Система координат
В координатах игры вертикальная ось Y: уровень моря около 0; отрицательное значение — глубина под водой, положительное — высота над водой. Диапазоны ниже относятся к типичной глубине морского дна в биоме, если не сказано иначе. Для наземных регионов высота поверхности не равна глубине дна.

## Диапазоны дна основных биомов
Источник диапазонов: SN Database; это глубины участков дна, где обычно размещаются точки/объекты, а не единая высота всего биома.

| Биом | Диапазон дна |
|---|---:|
| Sparse Arctic Zone | 0–68 м |
| West Iceberg Zone | 0–232 м |
| East Iceberg Zone | 0–342 м |
| Glacial Bay | 0–71 м |
| Twisty Bridges | 16–346 м |
| Thermal Spires | 21–280 м |
| Purple Vents | 33–434 м |
| Arctic Kelp | 35–186 м |
| Lily Pads | 67–545 м |
| Glacial Pass | 100–219 м (подземная/переходная зона) |
| Tree Spires | 115–468 м |
| Koppa Mining Site | 125–314 м (подземная шахта) |
| World Edge | 237–570 м |
| Crystal Caverns | 462–760 м |
| Fabricator Caverns | 695–1089 м |
| Delta Island | 0–64 м по карте объектов; поверхность острова местами выше уровня моря |
| Glacial Basin | 0–8 м в подводных/водных точках; основная территория — суша |
| Arctic Spires | наземная ледовая область, не морская глубина |

## Топологические связи — что считать установленным
Карта Below Zero имеет сложную геометрию: зоны могут подходить друг к другу на разных высотах, а проход между ними может идти через пещеру или вертикальную трещину. Поэтому связи ниже разделены на подтверждённые по региональной карте и требующие точной трассировки.

| Биом/область | Известные соседние/переходные зоны | Уровень и тип перехода |
|---|---|---|
| Shallow Twisty Bridges | Twisty Bridges, Sparse Arctic/Arctic открытая вода | Мелководный переход; мосты и арки на нескольких высотах |
| Twisty Bridges | Shallow Twisty Bridges, Deep Twisty Bridges, Arctic Kelp и Purple Vents по краям карты | Средняя глубина; арки, тоннели, вертикальные провалы |
| Deep Twisty Bridges | Twisty Bridges, Deep Lilypads/пещерные ответвления и Sanctuary Zero cave network | Глубокие тоннели и пещерные входы; точные контакты сверять по карте |
| Thermal Spires | Purple Vents, Shallow Twisty Bridges, Koppa Mining Site entrance | Скальные переходы и подводный вход в шахту |
| Purple Vents | Thermal Spires, Deep Purple Vents, Tree Spires и Crystal Caves подходы | От мелкой/средней глубины к глубоким пещерам |
| Arctic Kelp | Sparse Arctic, Arctic Kelp Caves, Glacial Connection/переходные участки | Лесные коридоры и пещерные карманы |
| Lily Pads | Tree Spires, Deep Lilypads Cave, Lilypads Crevice | Вертикальные колонны, глубокая трещина и пещерные спуски |
| Tree Spires | Purple Vents, Lily Pads, Crystal Caves | Скальные шпили и переход к кристаллической пещерной системе |
| Crystal Caves | Tree Spires, Deep Purple Vents, Deep Crystal Caves | Пещерные входы, кристаллические залы и глубокие проходы |
| Fabricator Caverns | Deep Crystal Caves / глубокая пещерная сеть | Глубокий подземный уровень |
| Glacial Basin | Glacial Connection, Arctic Spires, Delta Island/ледовые наземные маршруты через поверхность | Наземные ледовые проходы и подводный выход |
| Glacial Connection | Glacial Basin и подводная область выхода | Подземный вертикальный/наклонный переход |
| Koppa Mining Site | Thermal Spires (вход), внутренние шахтные камеры | Входная шахта с переходом на глубины около 125–314 м |
| Arctic Spires | Glacial Basin через ледовые/наземные маршруты; подводные края к Arctic/айсбергам | Надводный ледовый уровень; не сравнивать напрямую с глубиной морского дна |
| West/East Iceberg Zones | Arctic/Sparse Arctic и соседние открытые арктические воды | Айсберги и подводные основания; точные границы различаются по стороне карты |

## Высотные слои
| Слой | Диапазон | Примеры |
|---|---:|---|
| Надводный ледовый | Y > 0 | Arctic Spires, Glacial Basin, Delta Island |
| Прибрежное мелководье | 0–100 м | Sparse Arctic, Glacial Bay, Shallow Twisty Bridges |
| Средний подводный | 100–350 м | Twisty Bridges, Thermal Spires, Arctic Kelp, Koppa |
| Глубокий подводный | 350–600 м | Deep Purple Vents, Deep Lilypads, Tree Spires, World Edge |
| Пещерный глубоководный | 460–760 м | Crystal Caverns |
| Глубокий инопланетный комплекс | 695–1089 м | Fabricator Caverns |

## Обязательная точность
- «Соседствует» не означает «соединён прямым плавательным проходом».
- Для каждого перехода отдельно хранить тип: открытая вода, скальный проход, пещера, ледовый тоннель, наземная тропа.
- Для наземных регионов завести отдельные значения высоты над морем; не подменять их диапазоном морского дна.
- Не использовать один диапазон из стороннего гайда как точную высоту всех объектов.
- Точные границы, стороны света и координаты входов ещё требуют привязки к интерактивной карте.

Источники:
- https://www.subnauticadatabase.com/below-zero/biomes/
- https://www.subnauticadatabase.com/below-zero/map/
- https://subnauticamap.com/
- https://steamcommunity.com/sharedfiles/filedetails/?id=2486384698


## Площадь биомов (горизонтальная проекция)

Площадь указана в км² по картографическим данным PinDrop, построенным по данным игрового набора. Это горизонтальная площадь карты, а не объём биома и не размеры его сторон.

| Биом/область | Площадь |
|---|---:|
| Arctic Kelp | 0,16 км² |
| Arctic Spires | 0,61 км² |
| Delta Island | 0,05 км² |
| East Iceberg Zone | 0,40 км² |
| Glacial Basin | 0,47 км² |
| Glacial Bay | 0,12 км² |
| Lily Pads | 0,60 км² |
| Purple Vents | 0,25 км² |
| Sparse Arctic Zone | 0,29 км² |
| Thermal Spires | 0,29 км² |
| Tree Spires | 0,27 км² |
| Twisty Bridges (включая мелководный вариант в агрегированной записи источника) | 0,27 км² |
| West Iceberg Zone | 0,25 км² |
| World Edge / внешняя область | 0,54 км² |

Для Crystal Caverns, Fabricator Caverns, Glacial Pass и Koppa Mining Site источник не даёт сопоставимой площади подземного пола; значение оставлено неизвестным. Outpost Zero — точка интереса, не самостоятельный природный биом, поэтому его 0,04 км² не включены в сумму биомов. Подробные машинные записи: [BIOME_SIZES.json](BIOME_SIZES.json).

Источник: https://pindrop.gg/subnautica-below-zero/biomes (обработка карты и игровых данных; проверено 2026-12-02).