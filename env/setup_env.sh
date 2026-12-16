#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
echo "[1/3] 创建 conda 环境 stbd（首次约需 5-10 分钟）..."
conda env create -f environment.yml
echo "[2/3] 注册 Jupyter 内核..."
conda run -n stbd python -m ipykernel install --user --name stbd --display-name "Python (stbd)"
echo "[3/3] 检查安装..."
conda run -n stbd python -c "import geopandas, sklearn, folium, openai; print('OK  geopandas', geopandas.__version__, '| openai', openai.__version__)"
echo "完成。启动方式：conda activate stbd  然后  jupyter lab ，内核选 \"Python (stbd)\""
