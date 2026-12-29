# Homebrew Tap for 抛猫（DropCat）

官方仓库：<https://github.com/ChaoCcWang/DropCat>

## 默认安装：无界面 Runtime Core + CLI + Web（Formula）

```bash
brew tap ChaoCcWang/dropcat
brew install dropcat
```

或一条命令直接安装：

```bash
brew install ChaoCcWang/dropcat/dropcat
```

启动用户态后台服务并打开浏览器端（**切勿使用 `sudo`**）：

```bash
brew services start dropcat
dropcat status
dropcat web open
```

## 可选安装：原生 macOS 桌面应用（Cask）

```bash
brew install --cask ChaoCcWang/dropcat/dropcat
```

## 升级

```bash
brew update
brew upgrade dropcat
# 若安装了桌面端：
brew upgrade --cask dropcat
```
