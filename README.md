# MenuGuard

MenuGuard 是一个轻量级 macOS 菜单栏隐藏工具，用来替代 Hidden Bar 的基础隐藏/展开能力。

它只保留两个菜单栏控制点：一个箭头按钮和一个分隔符按钮。你可以把想隐藏的菜单栏图标拖到分隔符左侧，然后通过箭头展开或折叠，避免菜单栏项目过多时在刘海屏 MacBook 上被挤到不可见区域。

## 功能

- 轻量常驻菜单栏，无 Dock 图标。
- 支持展开/折叠菜单栏图标。
- 支持启动时保持展开。
- 支持展开后定时自动折叠。
- 支持开机自动启动。
- 右键箭头或点击分隔符会显示相同菜单。
- 固定 16px 图标尺寸，减少不必要设置和状态监听。

## 系统要求

- macOS 13.0 或更高版本
- Swift 5.9 或更高版本

## 构建

在项目根目录执行：

```sh
make app
```

构建完成后，应用会生成在：

```text
.build/release/MenuGuard.app
```

在当前机器上，真实路径是：

```text
/Users/ming/Downloads/hidden-develop/MenuGuard/.build/release/MenuGuard.app
```

其中 `.build/release` 是 SwiftPM 指向架构 release 目录的符号链接，实际 app bundle 位于：

```text
/Users/ming/Downloads/hidden-develop/MenuGuard/.build/arm64-apple-macosx/release/MenuGuard.app
```

## 运行

```sh
make run
```

或者直接打开：

```sh
open .build/release/MenuGuard.app
```

## 安装

构建后可以把 `.build/release/MenuGuard.app` 复制到 `/Applications`：

```sh
cp -R .build/release/MenuGuard.app /Applications/MenuGuard.app
```

如果 macOS 首次打开时提示安全限制，可以在“系统设置 > 隐私与安全性”中允许打开。

## 使用方式

1. 启动 MenuGuard 后，菜单栏会出现箭头和分隔符两个图标。
2. 按住 `Command`，拖动其他菜单栏图标到分隔符左侧。
3. 点击箭头可以展开或折叠分隔符左侧的图标。
4. 点击分隔符或右键箭头，可以打开设置和退出菜单。

## 设置项

- 开机自动启动：登录 macOS 后自动启动 MenuGuard。
- 启动时保持展开：启动后先展示隐藏区域，方便找回图标。
- 展开后定时折叠：展开一段时间后自动折叠。
- 折叠延迟：设置自动折叠等待时间，范围为 3 到 120 秒。

## 测试

```sh
make test
```

## 清理

```sh
make clean
```

