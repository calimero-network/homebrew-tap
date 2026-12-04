class Merod < Formula
  desc "Calimero node: runs apps, and a development cluster with merod local"
  homepage "https://github.com/calimero-network/core"
  version "1.0.0-rc.41"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.41/merod_aarch64-apple-darwin.tar.gz"
    sha256 "e42c705475525d8984e27b8a1421395d6060e78bb711f85ac48c2a19fc8ada58"
  elsif OS.mac? && Hardware::CPU.intel?
    odie "merod 1.0.0-rc.41 has no Intel macOS build"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.41/merod_aarch64-unknown-linux-gnu.tar.gz"
    sha256 "59f12a85f2d91602fa35e80e911f06a8a20b28ac06bb5706526471793f64661f"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/calimero-network/core/releases/download/1.0.0-rc.41/merod_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "6252011b35c007a8a74fa893823b42ffe2349915d9fca4201f665fec69c2b7a2"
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
