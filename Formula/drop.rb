# Generado por scripts/update.mjs a partir del SHA256SUMS firmado de v0.16.0.
# No lo edites a mano: el siguiente update lo pisa.
class Drop < Formula
  desc "Peer-to-peer file transfer, end-to-end encrypted, with a code you can say aloud"
  homepage "https://drop.oloxx.dev"
  version "0.16.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Oloxx/drop/releases/download/v0.16.0/drop-v0.16.0-macos-arm64.tar.gz"
      sha256 "6abeef28b5e782780f9c96a9d1a7a502ab079613802d9f22eb632b0bc87a9b88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Oloxx/drop/releases/download/v0.16.0/drop-v0.16.0-linux-arm64.tar.gz"
      sha256 "2facef38cc72ac3b7fae7a630ffe43d4c8e437db8ac14ba4712f67cae5eae069"
    end
    on_intel do
      url "https://github.com/Oloxx/drop/releases/download/v0.16.0/drop-v0.16.0-linux-x64.tar.gz"
      sha256 "3e55b45d2bdfaeb27b2db72bb3e13f1552f9e8dd70c7c4faf76a7477ae628fda"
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
