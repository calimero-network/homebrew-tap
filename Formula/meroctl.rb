class Meroctl < Formula
  desc "Calimero's command line: make, ship and run apps, and reach nodes"
  homepage "https://github.com/calimero-network/core"
  version "1.0.0-rc.40"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.40/meroctl_aarch64-apple-darwin.tar.gz"
    sha256 "af5e02864b9aad0fd99d1891ca42a303b9a02186a8fd9a0980b79bf9c319633f"
  elsif OS.mac? && Hardware::CPU.intel?
    odie "meroctl 1.0.0-rc.40 has no Intel macOS build"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.40/meroctl_aarch64-unknown-linux-gnu.tar.gz"
    sha256 "02648961994f592a8101c306f45d444e9774ae35c015cfd946208a971533572d"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.40/meroctl_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "87357ad69db5ad81a3b6aeb582172804ce9f313d75a0e6a4f573c1773dbdbe09"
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
