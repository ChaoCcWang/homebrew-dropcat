class Dropcat < Formula
  desc "Headless LAN E2E encrypted chat Runtime Core, CLI, and Web UI"
  homepage "https://github.com/ChaoCcWang/DropCat"
  version "0.1.23"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/ChaoCcWang/DropCat/releases/download/v0.1.23/dropcat-runtime-0.1.23-macos-universal.tar.gz"
    sha256 "7cb1d6e32f26971cf47771ff81419a21df6478fdd28a95e8f6a0b00e78b4a1d6"
  end

  on_linux do
    on_arm do
      url "https://github.com/ChaoCcWang/DropCat/releases/download/v0.1.23/dropcat-runtime-0.1.23-linux-aarch64.tar.gz"
      sha256 "b813999dd97a9b7c32d3e95a133c4b520598b30034121201adcea4411fe1a804"
    end
    on_intel do
      url "https://github.com/ChaoCcWang/DropCat/releases/download/v0.1.23/dropcat-runtime-0.1.23-linux-x86_64.tar.gz"
      sha256 "81031394846390c26cd74d70616e322b25e4fb44f39c1af6b8dcd559602c946a"
    end
  end

  def install
    bin.install "bin/dropcatd", "bin/dropcat"
    (pkgshare/"web-ui").install Dir["share/dropcat/web-ui/*"]
  end

  service do
    run [opt_bin/"dropcatd", "--web-ui-dir", opt_pkgshare/"web-ui"]
    keep_alive successful_exit: false
    process_type :background
    log_path var/"log/dropcatd.log"
    error_log_path var/"log/dropcatd.err.log"
  end

  def caveats
    <<~EOS
      启动后台 Runtime Core（请以当前普通用户运行，切勿使用 sudo）：
        brew services start dropcat

      查看运行状态或一键打开浏览器 Web 端：
        dropcat status
        dropcat web open

      如需安装原生 macOS 桌面应用（Cask）：
        brew install --cask ChaoCcWang/dropcat/dropcat
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dropcat --version")
    assert_match version.to_s, shell_output("#{bin}/dropcatd --version")
    assert_path_exists pkgshare/"web-ui/index.html"
  end
end
