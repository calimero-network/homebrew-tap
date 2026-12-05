class Merod < Formula
  desc "Calimero node: runs apps, and a development cluster with merod local"
  homepage "https://github.com/calimero-network/core"
  version "1.0.0-rc.42"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.42/merod_aarch64-apple-darwin.tar.gz"
    sha256 "d7e61d2076fd904b99e98f54914e06be34154a9f2d78427c025390c157377071"
  elsif OS.mac? && Hardware::CPU.intel?
    odie "merod 1.0.0-rc.42 has no Intel macOS build"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.42/merod_aarch64-unknown-linux-gnu.tar.gz"
    sha256 "f2d12ea9441f3abcf6a81d8800136250796cbc46792d3ad7c0b05c48d376edb7"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.42/merod_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e495e59ec473c39a53be7736ea9b3c72923712352086972d13e2ad96f6293397"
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
