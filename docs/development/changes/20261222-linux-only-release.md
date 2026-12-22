# 20261222-linux-only-release

- 2026-12-22（Asia/Shanghai），关联 CPR-07、CPR-08，状态为本地验证通过。
- GitHub Actions 第 126、127 次运行因 macOS ARM64 托管运行器未接单而中止。按用户要求，新版仅支持 Linux x86_64 和 ARM64。

## 实际变化

- 文档更新了安装说明、构建示例、发版手册、架构和功能表。历史验收快照保持原样。
- 测试覆盖双架构完整性、历史三平台记录复核、Linux 摘要不匹配及正式版和预览版附件核验。
- 打包与宿主下载共用 Linux 目标映射。复用时保留 Linux 的 maxGlibc，只核对历史记录中的 Linux 项，不改写旧记录或删除已发布附件。
- 持续集成移除旧包验证和重建矩阵中的 macOS 任务及 Homebrew 依赖安装分支。两个 Linux 目标必须全部通过。新发布包含两个包、checksums.txt 和 verification.json。

## 验证范围

- macOS ARM64 上运行 Python 3.12 离线单测 24 项通过。actionlint、Shell 语法、两组矩阵与打包参数检查通过。
- 在远端 main（`f6fd80e`）的独立 Git 副本上应用本次补丁后，24 项测试、actionlint 和 tidy 暂存检查通过。
- 保留正式回归夹具和 Linux 构建所需的 glibc 版本诊断，无本任务临时日志、断点或调试入口。GitNexus 按配置停用。
- 未执行远端双架构工作流、真实 Linux 宿主 smoke 或发布。历史发布附件不变。
