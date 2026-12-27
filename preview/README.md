# BloodUI Preview

运行 `./preview/build.sh`，然后双击 `dist/Codex Sweep Preview.app`。使用 Blood 0.0.24 和 Mail-0/BloodUI 的 21ca1f3 版本。

预览版只读扫描 CODEX_HOME（默认 ~/.codex），按会话文件计数，包含 JSONL 和 ZST。会话占用不含应用回收区，Codex 总计包含根目录下的其他常规文件，按逻辑字节统计。界面沿用主程序的语言偏好，右上角可临时切换中文和英文。会话标题和路径保持原文。

每页 8 条，支持滚轮和翻页。表头全选覆盖当前分类的全部页面。归档、回收和恢复只在内存中模拟，刷新或重开即可回到真实数据。
