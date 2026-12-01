class Merod < Formula
  desc "Calimero node: runs apps, and a development cluster with merod local"
  homepage "https://github.com/calimero-network/core"
  version "1.0.0-rc.40"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.40/merod_aarch64-apple-darwin.tar.gz"
    sha256 "b2dbb849680e385dd4c4b252fdd1fb25609017ab5110233dd5dacb4ee1e15f65"
  elsif OS.mac? && Hardware::CPU.intel?
    odie "merod 1.0.0-rc.40 has no Intel macOS build"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.40/merod_aarch64-unknown-linux-gnu.tar.gz"
    sha256 "015e60d2e129d0ef4dce618bd5d48b8b049c138ce4c93f68505dae5c3e444fc3"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.40/merod_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "fd2b3bf0afff67d8d4df72ba1f289993d47c9b490924b45ebedce48e2c7328c9"
  else
    odie "Unsupported platform"
  end

  def install
    bin.install "merod"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/merod --version")
  end
end
