class Merod < Formula
  desc "Calimero node: runs apps, and a development cluster with merod local"
  homepage "https://github.com/calimero-network/core"
  version "1.0.0-rc.44"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.44/merod_aarch64-apple-darwin.tar.gz"
    sha256 "b8daf5793e58c374ed4de9e4a94e28bfac3864de12baa89bea760ff29957c751"
  elsif OS.mac? && Hardware::CPU.intel?
    odie "merod 1.0.0-rc.44 has no Intel macOS build"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.44/merod_aarch64-unknown-linux-gnu.tar.gz"
    sha256 "956da97f378ea2555809a79c25df6e2590e0bca937723d9a3f6d4aa508c4e732"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.44/merod_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "fbcb469e2b39c7d4619217e73155817022fe5dcd08189a8e8b8175228074ca20"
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
