# Codex Sweep

使用 Blood 0.0.24 和原生 ui.kit 检查、筛选和清理本机 Codex 会话。

<img src="docs/sessions.png" width="850" alt="使用模拟数据渲染的 Codex 会话清单">

## 运行

已在 Apple Silicon macOS 编译。安装 [Blood](https://github.com/anomalyco/blood/releases/tag/v0.0.24) 和 Xcode 命令行工具。首次构建需要联网获取锁定的 UI 依赖。系统废纸篓和永久清理分别使用 macOS 的 /usr/bin/trash 和 /usr/bin/sqlite3。

```sh
export PATH="$HOME/.blood/bin:$PATH"
blood check
blood lint
blood test
scripts/package-macos.sh
open "dist/Codex Sweep.app"
```

## BloodUI 预览版

[独立构建说明](preview/README.md) · [英文界面示例](docs/bloodui-x-en.png)

预览版只读扫描本地会话，归档、回收和恢复仅在内存中模拟。下方清理说明适用于主应用。

## 使用

默认目录为 ~/.codex，可用绝对路径 CODEX_HOME 指定。⌘K 搜索标题、路径和 ID，⌘, 打开设置。上下键、Home 和 End 定位，空格或回车切换选择。可按最后修改时间筛选 7、30、90 天以前的文件，按大小或更新时间降序排列。点击前三张统计卡可切换会话范围。点击整行或左侧复选框选择会话，红色进度条显示选中比例。全选和确认只作用于当前筛选范围。语言、外观和默认删除方式保存在 Codex 根目录的 .sweep-settings。

列表按文件统计。标准 rollout 的 JSONL 和 ZST 副本在同一目录且都可见时联选。标题来自 session_index.jsonl 的前 16 MiB，工作目录来自未压缩文件的前 32 KiB。无法读取时显示时间及 ID。大小统计使用逻辑字节数，不等同于实际可回收空间。

## 清理范围

操作前关闭相关会话，避免同时修改同一目录。每次操作先核对确认清单。批处理逐项执行，不整体回滚。

- 归档移至 archived_sessions。恢复移至 sessions 根目录，不还原原日期子目录。
- 默认移入 macOS 系统废纸篓，从 Finder 恢复。也可选择应用回收区 sweep_trash，在应用内恢复。两者仍占用磁盘。
- 删除扫描到的最后一个副本时，系统废纸篓和永久删除还会处理 generated_images 中对应 UUID 的目录。应用回收区保留图片。
- 永久删除不可撤销，还会清理 thread_history_1.sqlite 和 state_5.sqlite 中该会话的相关记录。不会压缩数据库或重写 session_index.jsonl。关联清理失败时，文件可能已删除。
