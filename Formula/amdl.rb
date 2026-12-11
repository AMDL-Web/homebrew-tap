# Generated for v2.5.0 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.5.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.0/amdl_v2.5.0_darwin_arm64.tar.gz"
      sha256 "83c57d906ad6b58fd370ca822a0f1f3eb6940ef12d0ca40f78ca4a03db1981ee"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.0/amdl_v2.5.0_darwin_amd64.tar.gz"
      sha256 "f4b6981e22a8c226cded41e3e966ffc4d43f7b897ebae62150e08c69800e373c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.0/amdl_v2.5.0_linux_arm64.tar.gz"
      sha256 "af693fdc8e6837aafef49b4748ce8ff0b8a34a9aac4eed0d8c91219ee5eb542b"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.0/amdl_v2.5.0_linux_amd64.tar.gz"
      sha256 "6c2925954296309f9a833b29cc311d60376582388ac0d33469178ba891f2ab86"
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
    assert_match "\"version\":\"v2.5.0\"", shell_output("#{bin}/amdl version --fields client")
  end
end
