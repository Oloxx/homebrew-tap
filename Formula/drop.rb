# Generado por scripts/update.mjs a partir del SHA256SUMS firmado de v0.15.1.
# No lo edites a mano: el siguiente update lo pisa.
class Drop < Formula
  desc "Peer-to-peer file transfer, end-to-end encrypted, with a code you can say aloud"
  homepage "https://drop.oloxx.dev"
  version "0.15.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Oloxx/drop/releases/download/v0.15.1/drop-v0.15.1-macos-arm64.tar.gz"
      sha256 "8a5764e0b57755df71b6dee05ccdb79108a9f9dbe33ab948fcb36b05f1ef6727"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Oloxx/drop/releases/download/v0.15.1/drop-v0.15.1-linux-arm64.tar.gz"
      sha256 "d2663feac53235c24081e06581528fde1d68f0f6134cf4fef807bc9b2d2aec7f"
    end
    on_intel do
      url "https://github.com/Oloxx/drop/releases/download/v0.15.1/drop-v0.15.1-linux-x64.tar.gz"
      sha256 "0e88a55c1472cf2ac7c582c3a55e9d61536c3a888bab507c0383fdcfdd9ab2bb"
    end
  end

  def install
    # El tarball trae un solo ejecutable, drop-vX.Y.Z-<sistema>-<arquitectura>.
    bin.install Dir["drop-v*"].first => "drop"
  end

  test do
    assert_match "drop v#{version}", shell_output("#{bin}/drop --version")
  end
end
