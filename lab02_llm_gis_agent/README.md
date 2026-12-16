# Lab 02 · 搭建大模型 GIS 智能体

| 文件 | 用途 |
|---|---|
| `lab02_llm_gis_agent_student.ipynb` | 学生版：代码骨架 + 思考题答案 |
| `lab02_llm_gis_agent_solution.ipynb` | 教师版：完整代码 |

数据与实验一相同：`input/train.csv`（默认抽样 30 万条）。依赖：`pandas` `numpy` `geopandas` `scikit-learn` `openai`。

## 课前准备

* **API 配置**：任务 0 中的 `BASE_URL`、`MODEL` 两行；更换服务商时只改这两行。
* **密钥**：不写进 notebook。运行时在输入框粘贴，或启动 Jupyter 前设置环境变量 `DEEPSEEK_API_KEY`。课后在平台上作废共享密钥。
* **用量**：完整跑一遍约 2 万 token。
* **数据安全**：经第三方中转的请求内容对中转方可见；本实验只发送公开的出租车汇总数据。

## 课堂结构（≈90 min）

| 任务 | 内容 | 用时 |
|---|---|---|
| 0 | 准备 | 5 min |
| 1 | 读懂范例工具 `query_pickups`（函数 + 说明书） | 15 min |
| 2 | 照着范例做 OD 查询工具 `od_trips` | 25 min |
| 3 | 智能体循环（补全 3 处） | 15 min |
| 4 | 5 题评测、错误分类、只改提示词修复错题 | 30 min |

## 测试说明

代码在合成数据和模拟的模型返回（mock）上完整跑通；真实 API 已由任课教师试跑。
