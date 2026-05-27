AI Prompt Updates — 变更说明

包含的变更：

- .prompt.md — 主模板，已重写为结构化、分阶段工作流，添加 secrets 处理、缺失文件处理、输出格式、回退与超时策略。
- .prompt.frontend.md — 前端子域 prompt 模板（workspace 级）。
- .prompt.backend.md — 后端子域 prompt 模板（workspace 级）。
- .agent.md — agent 配置，已补充沙箱证明、低风险定义、回退策略与错误处理。

建议操作：
1. 在仓库根目录打开 PowerShell。
2. 运行：
   .\commit_changes.ps1
   - 该脚本会检查 Git、创建 `ai/prompt-updates` 分支并提交所有更改。
3. 若需要，将分支推送并创建草案 PR：
   git push -u origin ai/prompt-updates

如果你希望我生成一个可应用的补丁文件（.patch）以供手动应用，请回复“生成补丁”。