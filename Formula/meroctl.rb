class Meroctl < Formula
  desc "Calimero's command line: make, ship and run apps, and reach nodes"
  homepage "https://github.com/calimero-network/core"
  version "1.0.0-rc.43"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.43/meroctl_aarch64-apple-darwin.tar.gz"
    sha256 "16b12d356f463da84ee09cb181a13b7cf1bec8623f19be9e1b1ae6f7e8ac17e7"
  elsif OS.mac? && Hardware::CPU.intel?
    odie "meroctl 1.0.0-rc.43 has no Intel macOS build"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.43/meroctl_aarch64-unknown-linux-gnu.tar.gz"
    sha256 "86d8a88dcbc1e7751d1c265069db9b01f1edfa31fd7014845ddb93e1a38cefff"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.43/meroctl_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "16b56f5259bb58bed8321fdc2616200fe8b93e355d294790e64d5334fb6dc231"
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
