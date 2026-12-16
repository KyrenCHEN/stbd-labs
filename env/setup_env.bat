@echo off
chcp 65001 >nul
echo [1/3] 创建 conda 环境 stbd（首次约需 5-10 分钟）...
call conda env create -f "%~dp0environment.yml" || goto :error
echo [2/3] 注册 Jupyter 内核...
call conda run -n stbd python -m ipykernel install --user --name stbd --display-name "Python (stbd)" || goto :error
echo [3/3] 检查安装...
call conda run -n stbd python -c "import geopandas, sklearn, folium, openai; print('OK  geopandas', geopandas.__version__, '| openai', openai.__version__)" || goto :error
echo.
echo 完成。启动方式：conda activate stbd  然后  jupyter lab ，内核选 "Python (stbd)"
pause
exit /b 0
:error
echo.
echo 安装失败，请把上面的报错截图发给老师。
pause
exit /b 1
