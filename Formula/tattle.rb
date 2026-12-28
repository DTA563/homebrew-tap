class Tattle < Formula
  desc "Lightweight CLI that traces package installs and scripts for suspicious behavior"
  homepage "https://github.com/DTA563/Tattle"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DTA563/Tattle/releases/download/v0.6.0/tattle-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "1d87556d31c96724d17da90d88bb5628b3c2df69dbfd7864e7a65f7b9191db38"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/DTA563/Tattle/releases/download/v0.6.0/tattle-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d74a369aead65dad0382ac6fe8d480b9f3536533c2412813b8d3b93bb8a3ed93"
    elsif Hardware::CPU.intel?
      url "https://github.com/DTA563/Tattle/releases/download/v0.6.0/tattle-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "204f612214c512aff750e941a8e70eed894f7a72e3c1a56becce24f3287a9738"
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
