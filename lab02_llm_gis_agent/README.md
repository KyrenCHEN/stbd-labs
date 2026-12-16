# Lab 02 · 搭建大模型 GIS 智能体

| 文件 | 用途 |
|---|---|
| `lab02_llm_gis_agent_student.ipynb` | 学生版：代码骨架 + 思考题答案 |
| `lab02_llm_gis_agent_solution.ipynb` | 教师版：完整代码 |

数据与实验一相同：`input/train.csv`。依赖：`pandas` `numpy` `geopandas` `scikit-learn` `openai`。

## 教师课前准备

1. **申请 API Key**：登录 DeepSeek 开放平台（platform.deepseek.com），完成实名并少量充值，在 API Keys 页面创建一个密钥。
2. **控制风险**：全班共用一个 Key 时，只充少量金额（如 50 元），课后立即在平台上删除该 Key。不要把 Key 写进分发的 notebook；上课时让学生在弹出的输入框里粘贴，或设为环境变量 `DEEPSEEK_API_KEY`。
3. **核对模型名**：notebook 中 `MODEL = 'deepseek-v4-flash'`。DeepSeek 官方文档显示 `deepseek-chat` / `deepseek-reasoner` 已于 2026-07-24 停用。上课前到 api-docs.deepseek.com 核对一次，若名称有变只改这一行。
4. **试跑**：用教师版从头到尾跑一遍（约 5 分钟），确认任务 0 的连接测试能返回回答。
5. **环境**：机房执行 `pip install openai`。

## 课堂结构（≈90 min）

| 任务 | 内容 | 用时 |
|---|---|---|
| 0 | 数据与 API 连接 | 5 min |
| 1 | 工具设计：函数 + JSON 接口说明 | 25 min |
| 2 | 智能体循环（function calling） | 20 min |
| 3 | 5 题评测：标准答案、对错判定、错误分类 | 30 min |
| 4 | 只改提示词或工具说明，修复一个错误 | 10 min |

## 测试说明

代码在合成数据 + 模拟的大模型返回（mock）上完整跑通，覆盖了工具出错后模型自我纠正的路径；未用真实 DeepSeek API 测试，请课前按第 4 步试跑。
