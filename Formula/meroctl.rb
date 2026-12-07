class Meroctl < Formula
  desc "Calimero's command line: make, ship and run apps, and reach nodes"
  homepage "https://github.com/calimero-network/core"
  version "1.0.0-rc.44"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.44/meroctl_aarch64-apple-darwin.tar.gz"
    sha256 "37fb49aeb62aa9ca11336b5c36caa9b8632c9e4b267fc8acf9e525c888695048"
  elsif OS.mac? && Hardware::CPU.intel?
    odie "meroctl 1.0.0-rc.44 has no Intel macOS build"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.44/meroctl_aarch64-unknown-linux-gnu.tar.gz"
    sha256 "10d93af1aed2da9c86769d1b3481ad02194e3ad394514cd26d41f6a7ba25d7d0"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.44/meroctl_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a017b4a0835e07949b3f5aebbee8465e6ae6f7ca7e0bc44ea72e8f22545cacf4"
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
