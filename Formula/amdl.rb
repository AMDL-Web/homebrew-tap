# Generated for v2.5.2 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.5.2"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.2/amdl_v2.5.2_darwin_arm64.tar.gz"
      sha256 "5742aeee1e8ff438d9b342c67f259c48259a5641f7a437881c761ef775afd606"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.2/amdl_v2.5.2_darwin_amd64.tar.gz"
      sha256 "78bc793d7e9a6c175921411f3cbc35f8e6d7a081044fb280804eb577bae7bb57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.2/amdl_v2.5.2_linux_arm64.tar.gz"
      sha256 "11cfe2b046aa81010578e07000e22afe45c5f762aecbea52002da338461ce273"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.5.2/amdl_v2.5.2_linux_amd64.tar.gz"
      sha256 "d7d1332d35a09fdc282abeea1f057698419092b8e61e4ecc96c50406ae684e35"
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
    assert_match "\"version\":\"v2.5.2\"", shell_output("#{bin}/amdl version --fields client")
  end
end
