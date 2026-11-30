class Sysinfo < Formula
  desc "Live terminal dashboard for system resources and process ownership"
  homepage "https://github.com/ahnafnafee/sysinfo"
  version "0.1.3"
  license "AGPL-3.0-only"

  on_arm do
    url "https://github.com/ahnafnafee/sysinfo/releases/download/v0.1.3/sysinfo-v0.1.3-macos-arm64.tar.gz"
    sha256 "595a08e392f6dc8b8553c537807cb47b2755baaffa4566096cb5bfdf4f0010ef"
  end

  on_intel do
    url "https://github.com/ahnafnafee/sysinfo/releases/download/v0.1.3/sysinfo-v0.1.3-macos-x64.tar.gz"
    sha256 "9e12042fe4ef16c45eef66afa6f63ce1e46c4b3ab65b5731323a03629ba3d88d"
  end

  depends_on :macos

  def install
    bin.install "sysinfo"
    prefix.install "LICENSE", "third-party-licenses"
  end

  test do
    assert_equal "sysinfo v#{version}", shell_output("#{bin}/sysinfo --version").strip
  end
end
