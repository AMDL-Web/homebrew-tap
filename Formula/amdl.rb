# Generated for v2.6.4 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.6.4"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.4/amdl_v2.6.4_darwin_arm64.tar.gz"
      sha256 "81afbebdbcec11391aa05836918dfaca54e4e225ffa362076e47b57029b7c7c4"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.4/amdl_v2.6.4_darwin_amd64.tar.gz"
      sha256 "ce5d6d772430bd43c536f8c6262624ef0b5fdd0e6bcfbc9e8fbbf5383f0308e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.4/amdl_v2.6.4_linux_arm64.tar.gz"
      sha256 "a0a9c0535f467f043d1fb8e6b76287d7ce08ba07cde712b67d10e2590d7c29f0"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.4/amdl_v2.6.4_linux_amd64.tar.gz"
      sha256 "ec768dd62cc7d6e127d5d5915d64bc42835d5acfbcb09b2a035bb815ecd987ae"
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
    assert_match "\"version\":\"v2.6.4\"", shell_output("#{bin}/amdl version --fields client")
  end
end
