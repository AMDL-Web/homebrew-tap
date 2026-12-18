# Generated for v2.6.3 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.6.3"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.3/amdl_v2.6.3_darwin_arm64.tar.gz"
      sha256 "a3e33274f642cbdfb80be875d4bf82c0d7a0aab2553097e9cdd2fd9efae294e7"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.3/amdl_v2.6.3_darwin_amd64.tar.gz"
      sha256 "7babd28fdbd7fe9ff18f5ed3b5656495b29b4eb7ce76b6ec6456d8ce94f2ec38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.3/amdl_v2.6.3_linux_arm64.tar.gz"
      sha256 "1df5f2aaec689e6f926a6282adbfcceedf0f57de1f0ff4481dce6f3e51e27195"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.3/amdl_v2.6.3_linux_amd64.tar.gz"
      sha256 "ab0130c8deb85376ca624b8eb5c8b02da933720e62ff95db18a8fb10ae12e140"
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
    assert_match "\"version\":\"v2.6.3\"", shell_output("#{bin}/amdl version --fields client")
  end
end
