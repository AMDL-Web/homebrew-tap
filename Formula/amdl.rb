# Generated for v2.7.0 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.7.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.7.0/amdl_v2.7.0_darwin_arm64.tar.gz"
      sha256 "4bbc7d28282b33154be00c6990d4a0274d82c4ced6f8af76ff7f7058c6a84633"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.7.0/amdl_v2.7.0_darwin_amd64.tar.gz"
      sha256 "31199c818a7b2ddc052159e8823f252fa732def98610eb67ee455acf6f6f4293"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.7.0/amdl_v2.7.0_linux_arm64.tar.gz"
      sha256 "8ec3277e06c923db3f07caa1f101e43128e93459c0eb3490dfb775979596c202"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.7.0/amdl_v2.7.0_linux_amd64.tar.gz"
      sha256 "610b55cfb5c7e853dfd11f1a4c19bbe80def8bbe5f6be8e6b309bd2fb55b5fcf"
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
    assert_match "\"version\":\"v2.7.0\"", shell_output("#{bin}/amdl version --fields client")
  end
end
