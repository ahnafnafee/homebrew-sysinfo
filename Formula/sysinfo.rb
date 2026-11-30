class Sysinfo < Formula
  desc "Live terminal dashboard for system resources and process ownership"
  homepage "https://github.com/ahnafnafee/sysinfo"
  version "0.3.0"
  license "AGPL-3.0-only"

  on_arm do
    url "https://github.com/ahnafnafee/sysinfo/releases/download/v0.3.0/sysinfo-v0.3.0-macos-arm64.tar.gz"
    sha256 "31a90b21b4efd8ae2614f86dfd0e264496e29fc695a2036336ba26572ffd8bbb"
  end

  on_intel do
    url "https://github.com/ahnafnafee/sysinfo/releases/download/v0.3.0/sysinfo-v0.3.0-macos-x64.tar.gz"
    sha256 "e1237c97114ea577d065caac08b77a4ef335f27061fbd6f4845a0f2fbb06bc2e"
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
