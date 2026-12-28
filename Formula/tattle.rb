class Tattle < Formula
  desc "Lightweight CLI that traces package installs and scripts for suspicious behavior"
  homepage "https://github.com/DTA563/Tattle"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DTA563/Tattle/releases/download/v0.4.0/tattle-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "5de22f66d2a569a481322473e8d45cd3eb9d405c78f663e3050d42c6e9e06f0d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/DTA563/Tattle/releases/download/v0.4.0/tattle-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e50887c9368495fdca5a0885869cda14d6aac8ce7d57c2416045e6cb0ca3ac17"
    elsif Hardware::CPU.intel?
      url "https://github.com/DTA563/Tattle/releases/download/v0.4.0/tattle-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd556dd77ead4067e765f3d6645bec4cfe5252eb32f5349c20f984b9567fa93a"
    end
  end

  def install
    libexec.install "tattle"
    libexec.install "libtattle_macos_preload.dylib" if OS.mac?
    libexec.install "libtattle_linux_env_preload.so" if OS.linux?
    bin.write_exec_script libexec/"tattle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tattle --version")
  end
end
