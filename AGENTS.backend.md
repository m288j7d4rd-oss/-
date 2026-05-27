# 后端（Backend）AI 代理指南

用途：为处理后端代码、服务和数据库相关任务的 AI 代理提供安全、可操作的约束和检查点。

仓库探测要点
- 查找语言/依赖文件：`requirements.txt`, `pyproject.toml`, `setup.py`, `package.json`, `go.mod`, `pom.xml`, `build.gradle`。
- 查找运行/测试脚本：`scripts` 字段或 Makefile 中的 `build`, `test`, `run`。
- 查找基础设施与迁移：`migrations/`, `alembic.ini`, `prisma/`, `docker-compose.yml`, `Dockerfile`。

常见命令（按语言/框架）
- Python: `pytest`, `python -m pytest`, `alembic upgrade head`（在人工授权且备份后运行迁移）。
- Node: `npm test`, `npm run build`。
- Go: `go test ./...`。
- Java: `mvn test` 或 `gradle test`。

行为与安全约束
- 环境变量与凭据：**绝不** 在变更中硬编码密钥或凭据；对涉及密钥的修改先询问维护者。不要在 PR 中提交 `.env` 或 secrets。
- 数据库迁移：仅在有回滚计划或维护者批准下执行迁移命令。
- 权限与副作用：对影响生产或外部系统（异步任务、消息队列、第三方 API）的更改必须获得人工确认。

推荐代理工作流程
1. 发现：识别后端栈、测试命令与关键脚本。
2. 报告：列出可运行命令、关键文件与潜在风险（例如迁移、种子脚本）。
3. 执行轻量检查：运行单元测试或 linters（在沙箱或本地环境中）。
4. 修改与提交：限定范围的小改动，提交时包含测试覆盖和变更说明；对于架构级更改，创建草案 PR 并请求人工审阅。

为何有用
- 减少误改生产环境的风险，确保对后端系统的更改可追溯并有适当的人工把关。
