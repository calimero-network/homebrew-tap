class Merod < Formula
  desc "Calimero node: runs apps, and a development cluster with merod local"
  homepage "https://github.com/calimero-network/core"
  version "1.0.0-rc.39"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.39/merod_aarch64-apple-darwin.tar.gz"
    sha256 "348b03fe3e6062c0528e88ad67fa50e08670e485e954c404d8c1cd3eded6c449"
  elsif OS.mac? && Hardware::CPU.intel?
    odie "merod 1.0.0-rc.39 has no Intel macOS build"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.39/merod_aarch64-unknown-linux-gnu.tar.gz"
    sha256 "20c8a16d72d95e14d03aa3bf2fa7a107fbf5af7d82643e68691d38a7d8b62242"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.39/merod_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "5f568dbe75bcf0a27644fa3adfc89a982eaa8604dfe813169c50d24dabe917e5"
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
