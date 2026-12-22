# Generated for v2.7.1 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.7.1"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.7.1/amdl_v2.7.1_darwin_arm64.tar.gz"
      sha256 "a6a729404a93d4257183bd3f534f3d515ac2a38a62dcdd84d52c9f296b54933f"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.7.1/amdl_v2.7.1_darwin_amd64.tar.gz"
      sha256 "a58a4e599d7c7091a7ea72a46a7fc4dbd5d4abe14a02fb5b7ac1c1c7ac95c1d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.7.1/amdl_v2.7.1_linux_arm64.tar.gz"
      sha256 "71251aaa60f905ec0214512778ad4f55e206cd8608200756e3cd9b1655a88015"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.7.1/amdl_v2.7.1_linux_amd64.tar.gz"
      sha256 "47c3e9c62188766b2e33c141da340c9d53daa623f18bde797ef55cd95e56b893"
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
    assert_match "\"version\":\"v2.7.1\"", shell_output("#{bin}/amdl version --fields client")
  end
end
