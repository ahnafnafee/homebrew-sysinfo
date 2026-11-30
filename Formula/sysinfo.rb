class Sysinfo < Formula
  desc "Live terminal dashboard for system resources and process ownership"
  homepage "https://github.com/ahnafnafee/sysinfo"
  version "0.2.0"
  license "AGPL-3.0-only"

  on_arm do
    url "https://github.com/ahnafnafee/sysinfo/releases/download/v0.2.0/sysinfo-v0.2.0-macos-arm64.tar.gz"
    sha256 "439fec73e780e585b4a8fcb5933bb7bf3623e404d683bc984afc0a5411b3cd50"
  end

  on_intel do
    url "https://github.com/ahnafnafee/sysinfo/releases/download/v0.2.0/sysinfo-v0.2.0-macos-x64.tar.gz"
    sha256 "2395b5ea96cd7be0cec31b415c10721084c7c8e89cc1015d5cb6cde71069eddc"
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
