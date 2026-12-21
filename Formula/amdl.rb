# Generated for v2.6.7 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.6.7"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.7/amdl_v2.6.7_darwin_arm64.tar.gz"
      sha256 "362fda45785dfbb6a091ee96dd1ac1d1426ab83cbc37208e33578fd14671c8a9"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.7/amdl_v2.6.7_darwin_amd64.tar.gz"
      sha256 "167369142be87bb9060bad9ba71d684a850d4ef1b2968bbe93c52b2b78c5946a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.7/amdl_v2.6.7_linux_arm64.tar.gz"
      sha256 "bb776a505749ef47370814323b5ffec8fe3ff4cd1ab1f79771a190f382dc4b38"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.7/amdl_v2.6.7_linux_amd64.tar.gz"
      sha256 "7b2cdfe65592ae3be263bbec3450ce0db016c85a9d98d2f7f5a4c90f965f6f69"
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
    assert_match "\"version\":\"v2.6.7\"", shell_output("#{bin}/amdl version --fields client")
  end
end
