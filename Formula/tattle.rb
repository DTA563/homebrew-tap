class Tattle < Formula
  desc "Lightweight CLI that traces package installs and scripts for suspicious behavior"
  homepage "https://github.com/DTA563/Tattle"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DTA563/Tattle/releases/download/v0.5.0/tattle-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "e8495abe6626ccd2ccbd77dc54ea7bbcaca01414c1e09c68d1eef5da485dc643"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/DTA563/Tattle/releases/download/v0.5.0/tattle-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cac286fbe89c39b1c85dc06edf3261f63dc6362f73f05ff06b305fbdcce742b5"
    elsif Hardware::CPU.intel?
      url "https://github.com/DTA563/Tattle/releases/download/v0.5.0/tattle-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de4c87ef3fced22ce9446a8e461b8b88446d32f6e50cef1b7dc12ce4a735be12"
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
