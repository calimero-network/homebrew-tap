class Meroctl < Formula
  desc "Calimero's command line: make, ship and run apps, and reach nodes"
  homepage "https://github.com/calimero-network/core"
  version "1.0.0-rc.39"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.39/meroctl_aarch64-apple-darwin.tar.gz"
    sha256 "da658af4261a6aac6056bd396e3cd6140e2b6c23d7f307f779191f401064904a"
  elsif OS.mac? && Hardware::CPU.intel?
    odie "meroctl 1.0.0-rc.39 has no Intel macOS build"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.39/meroctl_aarch64-unknown-linux-gnu.tar.gz"
    sha256 "dc458121b0ce8b671d101373a687fc52901ab331fba749c976778380cf53b2f2"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.39/meroctl_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "52d6c39fa62a1c8d25f95b629f7bb77749ce681a245c8eb20a11cf2f8acb5a50"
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
