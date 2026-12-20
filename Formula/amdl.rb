# Generated for v2.6.5 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.6.5"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.5/amdl_v2.6.5_darwin_arm64.tar.gz"
      sha256 "de2e4d8bf379a4e56e1ab12209b74306e4ceddff23f9e2961815d1cb04bd8c09"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.5/amdl_v2.6.5_darwin_amd64.tar.gz"
      sha256 "98e09261c88d230435321459ddf51d42ccc495a24d5ae1c0d066b6e1d467a97a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.5/amdl_v2.6.5_linux_arm64.tar.gz"
      sha256 "6c825dbb947b9c49835d0867148f78765c32f2639086d2b8d9363528d19d0d28"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.5/amdl_v2.6.5_linux_amd64.tar.gz"
      sha256 "b20250c91fe60c0bb5136d2421181288b92c4e9aac7d2f280798bc2d24a406d7"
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
    assert_match "\"version\":\"v2.6.5\"", shell_output("#{bin}/amdl version --fields client")
  end
end
