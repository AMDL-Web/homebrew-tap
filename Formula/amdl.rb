# Generated for v2.6.0 by deploy/packaging/render.mjs; edit
# deploy/packaging/amdl.rb.tmpl in AMDL-Web/apple-music-downloader instead.
class Amdl < Formula
  desc "Apple Music downloader: CLI, MCP server and local backend"
  homepage "https://github.com/AMDL-Web/apple-music-downloader"
  version "2.6.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.0/amdl_v2.6.0_darwin_arm64.tar.gz"
      sha256 "ce0e299ef9a02868b0d7d769e9324435544677a553e64d2cf1c706b5f9d2d47e"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.0/amdl_v2.6.0_darwin_amd64.tar.gz"
      sha256 "ac809c5242419261b226b79af75d676bd6e15036952db0c9dc6843389d03556e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.0/amdl_v2.6.0_linux_arm64.tar.gz"
      sha256 "46949c90ac556b5fef3e9af40d5d05fa2ac822aaef438df25628078b7e649fa1"
    end
    on_intel do
      url "https://github.com/AMDL-Web/apple-music-downloader/releases/download/v2.6.0/amdl_v2.6.0_linux_amd64.tar.gz"
      sha256 "c3e80b1da2de0c112b9eec21460c9ba9fffcfd6fb86bc2ad624b814259a58594"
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
    assert_match "\"version\":\"v2.6.0\"", shell_output("#{bin}/amdl version --fields client")
  end
end
