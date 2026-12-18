# Generated for v2.6.2 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.6.2"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.2/amdl_v2.6.2_darwin_arm64.tar.gz"
      sha256 "d381c9eb39a1cf8bb39e55de60ba37ce3e4eb73d5a9453445f046465989b8de2"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.2/amdl_v2.6.2_darwin_amd64.tar.gz"
      sha256 "429ec8afc2cac9c71a9f07b1ce3fcbfa2a7c0ece60f18c5640d9964888ff3845"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.2/amdl_v2.6.2_linux_arm64.tar.gz"
      sha256 "b19adbb015855c1ce2301747fcc7ac84d8036acb69c5a62d8f7a04273eb6c1c6"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.2/amdl_v2.6.2_linux_amd64.tar.gz"
      sha256 "fa31029e2d71b7a14c54b658f62389fbd9cbcfa8938b602525c4e1296092445a"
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
    assert_match "\"version\":\"v2.6.2\"", shell_output("#{bin}/amdl version --fields client")
  end
end
