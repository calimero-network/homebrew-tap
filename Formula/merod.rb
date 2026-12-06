class Merod < Formula
  desc "Calimero node: runs apps, and a development cluster with merod local"
  homepage "https://github.com/calimero-network/core"
  version "1.0.0-rc.43"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.43/merod_aarch64-apple-darwin.tar.gz"
    sha256 "89daf6945ed6cbafc8aaedaa6a25a8745fa6cf053529a6d87d06ef4e499a22b9"
  elsif OS.mac? && Hardware::CPU.intel?
    odie "merod 1.0.0-rc.43 has no Intel macOS build"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.43/merod_aarch64-unknown-linux-gnu.tar.gz"
    sha256 "ffe31e8b8507639e5f2f2eccc123279de4b93f2b6727e8fdcbbd425508fc47a0"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.43/merod_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "2f7ea1603e9823eac683a824c9f2d3b6b12240ff69488c48fdd0ba0c0619bce9"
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
