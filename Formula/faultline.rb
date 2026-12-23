class Faultline < Formula
  desc "Deterministic fault-injection reverse proxy in Rust for local dev and CI"
  homepage "https://github.com/DTA563/faultline"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DTA563/faultline/releases/download/v0.4.0/faultline-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "848d776672ab944a5857e3ffdda68bdb7d93988bb45a2e1e4c98df61f292a5a2"
    else
      url "https://github.com/DTA563/faultline/releases/download/v0.4.0/faultline-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "52a6f8043c919f67a26f17085f8d927a1e86361b11f3590f517a66e841d80259"
    end
  end

  on_linux do
    url "https://github.com/DTA563/faultline/releases/download/v0.4.0/faultline-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e13579d909ef6d3d8d67e45ecd9bdc4d633bcf48250dcd84ca6d78dd222e8b98"
  end

  def install
    bin.install "faultline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/faultline --version")
  end
end
