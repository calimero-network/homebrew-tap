class Meroctl < Formula
  desc "Calimero's command line: make, ship and run apps, and reach nodes"
  homepage "https://github.com/calimero-network/core"
  version "1.0.0-rc.42"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.42/meroctl_aarch64-apple-darwin.tar.gz"
    sha256 "8dc83b307d5c5cf679e4dcecd6501a224ce566a4435e6117e32e5214573eecba"
  elsif OS.mac? && Hardware::CPU.intel?
    odie "meroctl 1.0.0-rc.42 has no Intel macOS build"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.42/meroctl_aarch64-unknown-linux-gnu.tar.gz"
    sha256 "42abe2495dd8e35715fd49c5d90e1f4eb87cf5d8bbf2997cd5ce049529394bd1"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.42/meroctl_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "52413534bd932454b510e1a85d98447a940d2e68e3372d4717f1b46cd8b99882"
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
