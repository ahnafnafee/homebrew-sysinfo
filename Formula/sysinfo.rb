class Sysinfo < Formula
  desc "Live terminal dashboard for system resources and process ownership"
  homepage "https://github.com/ahnafnafee/sysinfo"
  version "0.3.9"
  license "AGPL-3.0-only"

  on_arm do
    url "https://github.com/ahnafnafee/sysinfo/releases/download/v0.3.9/sysinfo-v0.3.9-macos-arm64.tar.gz"
    sha256 "ab4adc9904f85e446a3e468b6ae73e8e2da05dca4f9f92824940d268f22839cd"
  end

  on_intel do
    url "https://github.com/ahnafnafee/sysinfo/releases/download/v0.3.9/sysinfo-v0.3.9-macos-x64.tar.gz"
    sha256 "f9551a169a099a95d29a89dc0d40d984d86106cabefe8744b71d5475f0c02eee"
  end

  depends_on :macos

  def install
    libexec.install "sysinfo", *Dir["sysinfo-runtime-v#{version}"]
    bin.install_symlink libexec/"sysinfo"
    prefix.install "LICENSE", "third-party-licenses"
  end

  test do
    assert_equal "sysinfo v#{version}", shell_output("#{bin}/sysinfo --version").strip
  end
end
