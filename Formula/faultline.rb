class Faultline < Formula
  desc "Deterministic fault-injection reverse proxy in Rust for local dev and CI"
  homepage "https://github.com/DTA563/faultline"
  version "0.4.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DTA563/faultline/releases/download/v0.4.1/faultline-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "5064a151a8cfd6e95fd8dc4d439fecf952d55b4dbe434ffbc68ad4e0e0146e47"
    else
      url "https://github.com/DTA563/faultline/releases/download/v0.4.1/faultline-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "bb4709eadc2e1b66209bf058bb5059174959cf8b20d72f0b6013594f47cfcb34"
    end
  end

  on_linux do
    url "https://github.com/DTA563/faultline/releases/download/v0.4.1/faultline-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7d07a89a2236f090a574514be407b4b70e609476b1dce0707cc672f5c387e996"
  end

  def install
    bin.install "faultline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/faultline --version")
  end
end
