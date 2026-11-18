# Lab 01 · GeoPandas 与出租车时空大数据：检索、聚类、回归

| 文件 | 用途 |
|---|---|
| `lab01_geopandas_taxi_student.ipynb` | 学生版：演示 + 练习（代码骨架）+ 思考题答案 |
| `lab01_geopandas_taxi_solution.ipynb` | 教师版：同上，代码完整 |

## 数据（不入库）

```
input/
├── belgian_cities.shp …        # 演示部分
├── area_of_interest_.shp …     # 演示部分
└── train.csv                   # Kaggle: NYC Taxi Trip Duration
```

## 练习结构（≈90 min）

| 任务 | 知识点 | 用时 |
|---|---|---|
| 0 数据准备（已给） | 清洗、UTM 投影 | 5 min |
| 1 空间索引检索 | R-tree、Filter–Refine、假阳性率、时空联合查询 | 20 min |
| 2 DBSCAN 热点 | k-距离图、参数敏感性、链式效应、凸包热点、职住对比 | 30 min |
| 3 空间回归 | 格网编码、OLS、残差空间格局、空间目标编码与数据泄露 | 30 min |

依赖：`pandas` `numpy` `geopandas>=1.0` `pyogrio` `matplotlib` `scikit-learn` `folium`。Folium 底图使用高德瓦片，国内可直接访问。

## 环境兼容

已在 geopandas 1.2 / shapely 2.2 / pandas 3.0 / scikit-learn 1.9 上测试；代码不依赖新版专属 API（如 `union_all`、`predicate='dwithin'`），建议 geopandas ≥ 1.0：旧版默认用 fiona 写文件，配合 pandas ≥ 2.x 的新字符串类型时 `to_file` 会报错。
