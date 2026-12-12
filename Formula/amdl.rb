# Generated for v2.5.1 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.5.1"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.1/amdl_v2.5.1_darwin_arm64.tar.gz"
      sha256 "5bad316b37a84e201d594838290480347165c0bac18e69ce7fcfc908ee239369"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.1/amdl_v2.5.1_darwin_amd64.tar.gz"
      sha256 "20ed0e6986a1d2df3442485b89a5cc53696e18d95fed06f572cb5e5774f33b63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.1/amdl_v2.5.1_linux_arm64.tar.gz"
      sha256 "af4ce7850cf371b0221a417e2bdfbd67f2fab924426b605b7457d1766e3c3cc2"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.1/amdl_v2.5.1_linux_amd64.tar.gz"
      sha256 "085bcca1978417e709f786829dd764934b4a2ec9b224d0b6a3e85849b624c92e"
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
    assert_match "\"version\":\"v2.5.1\"", shell_output("#{bin}/amdl version --fields client")
  end
end
