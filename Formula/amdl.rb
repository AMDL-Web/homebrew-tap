# Generated for v2.7.2 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.7.2"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.7.2/amdl_v2.7.2_darwin_arm64.tar.gz"
      sha256 "f45e23bb43783f40185fa31e41477acfd960d14b07d301ce25b9024a78feb861"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.7.2/amdl_v2.7.2_darwin_amd64.tar.gz"
      sha256 "64a208d3c72faa020fa74a781f4447d29151d695b1d594086d64e86ef7ad53be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.7.2/amdl_v2.7.2_linux_arm64.tar.gz"
      sha256 "31b4a63f5400c036459b95c2ad008537b5637e611df23c0c10eb03a771ff8e5a"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.7.2/amdl_v2.7.2_linux_amd64.tar.gz"
      sha256 "8338c0fa4965a4a5e8c774159a56438e21332c5f7e4b16aea94c665bbdcae59e"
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
    assert_match "\"version\":\"v2.7.2\"", shell_output("#{bin}/amdl version --fields client")
  end
end
