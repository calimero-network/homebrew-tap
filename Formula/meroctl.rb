class Meroctl < Formula
  desc "Calimero's command line: make, ship and run apps, and reach nodes"
  homepage "https://github.com/calimero-network/core"
  version "1.0.0-rc.41"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.41/meroctl_aarch64-apple-darwin.tar.gz"
    sha256 "eef9c4c133dbc704dc0b2b14d5da437fdcaeb06b2e136ed92f758ba9a04c4840"
  elsif OS.mac? && Hardware::CPU.intel?
    odie "meroctl 1.0.0-rc.41 has no Intel macOS build"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.41/meroctl_aarch64-unknown-linux-gnu.tar.gz"
    sha256 "a81a3d38dde3d2315f690184d8563fd62559cd8845f1821c16c3345eac7794b7"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.41/meroctl_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "0d6d285df57273f7eb9d8568b784fab850037eb131ffb485bee666ffb7e20f5d"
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
