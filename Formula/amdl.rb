# Generated for v2.6.1 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.6.1"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.1/amdl_v2.6.1_darwin_arm64.tar.gz"
      sha256 "44b865c9e6c2758fee0328c72aa32d92165b4b855322503eee1e7e17e03fe069"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.1/amdl_v2.6.1_darwin_amd64.tar.gz"
      sha256 "8eb258e4d5ef2b3f42617b71e049cea36e21f64f0ebc1155c4086c5661863da9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.1/amdl_v2.6.1_linux_arm64.tar.gz"
      sha256 "28c288a1a2d39438ad1213e53cf4e5de6c8f668ec01cbfb494a28e5a39114ecd"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.1/amdl_v2.6.1_linux_amd64.tar.gz"
      sha256 "407f3aaa3f9a8602a3b0765ce12f69543fb0f8070b86ebbc0a37fa425ac2af2b"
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
    assert_match "\"version\":\"v2.6.1\"", shell_output("#{bin}/amdl version --fields client")
  end
end
