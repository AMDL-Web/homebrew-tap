# Generated for v2.6.6 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.6.6"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.6/amdl_v2.6.6_darwin_arm64.tar.gz"
      sha256 "a8abbfb704b29609cd8c5584d265c807a48aa09f2140421ef2bb09c7d5db0c36"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.6/amdl_v2.6.6_darwin_amd64.tar.gz"
      sha256 "15caeb1dcc6ecb545086b82566dd8640edb55f391e5d1a5b0598fa3d7608814c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.6/amdl_v2.6.6_linux_arm64.tar.gz"
      sha256 "06fb53a583c6571eed78e72570665dde1801bc1944e4ef5ab8969abc5eb9711b"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.6/amdl_v2.6.6_linux_amd64.tar.gz"
      sha256 "855913893f2244889b5235c3da72a7a2e8e563fd28a22cddad672010f289e851"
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
    assert_match "\"version\":\"v2.6.6\"", shell_output("#{bin}/amdl version --fields client")
  end
end
