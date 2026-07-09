# Release Notes

## v0.1.0

初始可用版本，目标是提供一个更轻量、可控、容易恢复的 Hidden Bar 替代工具。

### Added

- 新增 MenuGuard macOS 菜单栏应用。
- 新增箭头按钮，用于展开和折叠菜单栏隐藏区域。
- 新增分隔符按钮，用于标记隐藏区域边界。
- 新增设置窗口。
- 新增开机自动启动设置。
- 新增启动时保持展开设置。
- 新增展开后定时自动折叠设置。
- 新增折叠延迟设置，范围为 3 到 120 秒。
- 新增自定义菜单栏 PNG 图标资源。
- 新增 SwiftPM 测试覆盖核心布局和偏好设置逻辑。
- 新增 `.gitignore`，忽略 `.build/` 等构建产物。

### Changed

- 菜单栏控制图标固定为 16px。
- 右键箭头和点击分隔符展示同一个菜单。
- 菜单跟随被点击的菜单栏按钮弹出。
- 设置菜单只保留“设置...”和“退出 MenuGuard”。
- 启动时不主动写入登录项状态，仅在用户修改设置时更新，以减少常驻操作。

### Removed

- 移除浮窗模式相关逻辑。
- 移除图标大小设置。
- 移除分隔符宽度设置。
- 移除设置页底部提示文案。
- 移除已废弃的浮窗 app 列表、helper app 启动映射和状态项扫描逻辑。

### Build

使用以下命令构建：

```sh
make app
```

构建产物路径：

```text
.build/release/MenuGuard.app
```

当前本机完整路径：

```text
/Users/ming/Downloads/hidden-develop/MenuGuard/.build/release/MenuGuard.app
```

