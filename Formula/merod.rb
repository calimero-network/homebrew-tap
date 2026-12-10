class Merod < Formula
  desc "Calimero node: runs apps, and a development cluster with merod local"
  homepage "https://github.com/calimero-network/core"
  version "1.0.0-rc.45"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.45/merod_aarch64-apple-darwin.tar.gz"
    sha256 "1bb18bfd4a79fca2f00e4f008cd8adc5a2d518f5de361f4a25fcd09a6d7c35ce"
  elsif OS.mac? && Hardware::CPU.intel?
    odie "merod 1.0.0-rc.45 has no Intel macOS build"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.45/merod_aarch64-unknown-linux-gnu.tar.gz"
    sha256 "4818a43a40b6eb849b850bd746e78b4b5e158d4520b48e9d73e1c2ea132a5c86"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.45/merod_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ac2a8137dbcd911f7fff5ccbdf720e7e58730d61610e7d17c08f5ccb836189e3"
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
