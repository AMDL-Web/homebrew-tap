# Generated for v2.5.3 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.5.3"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.3/amdl_v2.5.3_darwin_arm64.tar.gz"
      sha256 "ec385d1ba0e011241864c89e2c0b38b6b7d1419295fa58a06cdf102663aff20d"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.3/amdl_v2.5.3_darwin_amd64.tar.gz"
      sha256 "f6426c7c44c3826ca4e3ab3f3e93aa8636f6697349b612c63c3625286d2fdef2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.3/amdl_v2.5.3_linux_arm64.tar.gz"
      sha256 "3abcf8730ee19a596cd7a4d99c62581445c39b1c604321439bf6630117e0afdd"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.3/amdl_v2.5.3_linux_amd64.tar.gz"
      sha256 "9280d3716b112d248237f76eb73b9f00ce5e18bf784f7bf44f58e46b471f7940"
    end
  end

  def install
    bin.install "amdl"
  end

  def caveats
    <<~EOS
      To run the backend in the background from login:
        amdl service install
      https://github.com/AMDL-Web/apple-music-downloader/blob/main/docs/install.md
    EOS
  end

  test do
    # A refused server address keeps amdl version from looking for one.
    ENV["AMDL_URL"] = "http://127.0.0.1:1"
    assert_match "\"version\":\"v2.5.3\"", shell_output("#{bin}/amdl version --fields client")
  end
end
