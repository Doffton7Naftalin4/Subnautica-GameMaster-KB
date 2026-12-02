# Извлечение геометрии биомов из файлов игры

## Что делает скрипт

`tools/extract_biome_raster.py` читает бинарную карту биомов формата `biomeMap.bin` и рассчитывает для каждого кода:

- число ячеек и точную площадь 2D-проекции;
- прямоугольник границ в координатах растра;
- длину и ширину этого прямоугольника;
- периметр по границам ячеек;
- количество отдельных компонент связности;
- пары соседних классов и длину их общей границы.

Для формата Subnautica / Below Zero используется сетка 1024 × 1024, один байт на ячейку, шаг 4 м. Это подтверждено разбором файлов Subnautica и опубликованным разбором файлов Below Zero.

## Запуск

```bash
python tools/extract_biome_raster.py /path/to/biomeMap.bin \
  --labels /path/to/biomes.csv \
  --cell-size 4 \
  --output biome_raster_analysis.json \
  --geojson-output biome_polygons.geojson
```

Для цветной PNG-карты Below Zero (нужен Pillow: `pip install Pillow`):
```bash
python tools/extract_biome_raster.py /path/to/biomeMap.png \
  --png --labels /path/to/biome_colours.csv \
  --cell-size 4 --output below_zero_biomes.json
```
CSV для PNG: первый столбец — цвет `#RRGGBB`, последний — название класса. Без таблицы имён скрипт сохранит RGB-цвета как имена классов.

Если файл карты имеет другой размер, укажи `--width` и `--height`.

## Перевод координат растра в игровые X/Z

Скрипт намеренно НЕ угадывает начало координат и ориентацию осей. Сначала необходимо сопоставить минимум три хорошо известные точки карты с координатами игры, определить:
- X/Z игрового мира в центре пикселя (столбец 0, строка 0);
- направление роста X при движении вправо по растру;
- направление роста Z при движении вниз по растру.

После калибровки:
```bash
python tools/extract_biome_raster.py biomeMap.bin \
  --labels biomes.csv \
  --origin-x -2046 --origin-z 2046 \
  --x-sign 1 --z-sign -1
```
Числа в примере условные, их нельзя копировать без калибровки конкретной версии карты.

## Как читать результаты

- `length_grid_m` и `width_grid_m` — стороны axis-aligned bounding box, не длина извилистой береговой линии.
- `area_km2` — сумма площадей ячеек.
- `perimeter_m` включает внешний край растра; край карты следует учитывать отдельно при сравнении.
- `component_count_4_connected` считает отдельные части, связанные сторонами. Диагональное касание отдельной частью считается.
- `shared_boundary_m` — общая граница между классами, измеренная по сторонам ячеек; диагональное касание не считается границей.
- Подземные области, не кодируемые в плоском biome raster, нужно добавлять из 3D slot/spawner данных отдельными записями.

## Тесты

```bash
python -m unittest discover -s tests
```

## Источники и ограничения

- Subnautica: https://blog.rocketsoup.net/2024/07/16/subnautica-maps/
- Below Zero: https://pindrop.gg/subnautica-below-zero/biomes

Скрипт создаёт точные метрики исходного растра, но не заменяет проверку калибровки мировых координат и не строит 3D-геометрию пещер.


## Где искать игровые файлы (Steam, Windows)

Ориентировочные пути, зависящие от установки и версии:

- Subnautica: `Subnautica\Subnautica_Data\StreamingAssets\SNUnmanagedData\Build18\biomeMap.bin` и рядом `biomes.csv`.
- Below Zero: `SubnauticaZero\SubnauticaZero_Data\StreamingAssets\SNUnmanagedData\Expansion\biomeMap.png`.

Для Subnautica 2 структура данных меняется между сборками Early Access; универсальный путь к карте биомов не подтверждён. Не использовать старые координатные маски для новой версии без сверки.


## Экспорт полигонов

Для GeoJSON с отдельным полигоном каждого 4-связного компонента установи дополнительные пакеты:
```bash
pip install numpy affine rasterio
```
И добавь параметр `--geojson-output biome_polygons.geojson`. Если координатная привязка не задана, GeoJSON будет в локальных метрах растра. Чтобы получить мировые X/Z, сначала откалибруй начало координат и знаки осей по нескольким контрольным точкам, затем передай `--origin-x`, `--origin-z`, `--x-sign`, `--z-sign`.



## Калибровка произвольного преобразования X/Z

Если карта повёрнута или оси не совпадают строго со столбцами/строками, используй affine calibration. Подготовь CSV с координатами пикселей (нулевые col,row — центры ячеек) и соответствующими игровыми X/Z из известных точек:

```csv
col,row,x,z
120,340,-520,780
420,340,680,780
120,700,-520,-660
420,700,680,-660
```

Примерные числа выше — только формат, не готовая калибровка.

```bash
python tools/calibrate_biome_transform.py control_points.csv \
  --output biome_world_transform.json
python tools/extract_biome_raster.py biomeMap.bin \
  --labels biomes.csv \
  --transform-json biome_world_transform.json \
  --geojson-output biome_polygons.geojson
```

Калибровка требует минимум трёх не лежащих на одной прямой точек; рекомендуется 5–10 точек по разным частям карты и отдельные контрольные точки, не использованные в расчёте. Сохраняй RMSE и максимальную ошибку. Если ошибка велика, не публикуй мировые границы — сначала проверь ориентацию, масштаб и соответствие версии игры.
