# Generated for v2.8.0 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.8.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.8.0/amdl_v2.8.0_darwin_arm64.tar.gz"
      sha256 "0ece3bf4662e70b579441b803fd5d8566a58bc5be242478f393680c8555c3e63"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.8.0/amdl_v2.8.0_darwin_amd64.tar.gz"
      sha256 "eb3f64c64e3048dfb3b15586622697c070e8ca45518ce15c114ca36a616aeb01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.8.0/amdl_v2.8.0_linux_arm64.tar.gz"
      sha256 "1374a55fbc1ea3267f3e774b11bf1c94828202f336d73e10a29f6dfd3d972e2c"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.8.0/amdl_v2.8.0_linux_amd64.tar.gz"
      sha256 "fb8a70f4c94a7e88daae2fb96e6ceb3d3c9f9ff5c220f4ec155f197e6c41f5a7"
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
    assert_match "\"version\":\"v2.8.0\"", shell_output("#{bin}/amdl version --fields client")
  end
end
