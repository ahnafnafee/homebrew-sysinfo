class Sysinfo < Formula
  desc "Live terminal dashboard for system resources and process ownership"
  homepage "https://github.com/ahnafnafee/sysinfo"
  version "0.3.6"
  license "AGPL-3.0-only"

  on_arm do
    url "https://github.com/ahnafnafee/sysinfo/releases/download/v0.3.6/sysinfo-v0.3.6-macos-arm64.tar.gz"
    sha256 "335bf9696aa2747f3c373cbd1c0a7cf2fad0d5c149c7a7a29d9cda78a9e9131b"
  end

  on_intel do
    url "https://github.com/ahnafnafee/sysinfo/releases/download/v0.3.6/sysinfo-v0.3.6-macos-x64.tar.gz"
    sha256 "d77efed0a9da4418a5814a8ea784f821d95f5e03000bb8db1730911faad44d88"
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
