class Meroctl < Formula
  desc "Calimero's command line: make, ship and run apps, and reach nodes"
  homepage "https://github.com/calimero-network/core"
  version "1.0.0-rc.45"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.45/meroctl_aarch64-apple-darwin.tar.gz"
    sha256 "fcb1a2f02b1e1ff351235984bf06d764854dba030c6ac72585d22e3ce19c89fe"
  elsif OS.mac? && Hardware::CPU.intel?
    odie "meroctl 1.0.0-rc.45 has no Intel macOS build"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.45/meroctl_aarch64-unknown-linux-gnu.tar.gz"
    sha256 "d10fe3c75d6ca71d5f73a2badd083763629f8a8372115936d1b438d4c3321dbd"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.45/meroctl_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ba206f742316dcc230472eb43c53ebb070182042a08cabc16fa1f99d0f49613e"
  else
    odie "Unsupported platform"
  end

  def install
    bin.install "meroctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/meroctl --version")
  end
end
