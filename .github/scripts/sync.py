"""Render a formula from the verified macOS assets of the latest stable release."""

import json
import os
from pathlib import Path
import re
import subprocess

REPO = "ahnafnafee/sysinfo"
TAG_PATTERN = re.compile(r"v(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)")
SHA256_PATTERN = re.compile(r"[0-9a-f]{64}")
FORMULA = Path(__file__).resolve().parents[2] / "Formula" / "sysinfo.rb"


def gh(*args):
    return subprocess.check_output(["gh", *args, "--repo", REPO], encoding="utf-8")


def render(tag, statement):
    version = TAG_PATTERN.fullmatch(tag)
    if version is None or statement["predicate"].get("repository") != REPO or statement["predicate"].get("tag") != tag:
        raise ValueError("The release attestation did not identify the requested sysinfo release.")
    subjects = {entry.get("name"): entry["digest"].get("sha256") for entry in statement["subject"]}
    blocks = []
    for target, selector in (("arm64", "on_arm"), ("x64", "on_intel")):
        filename = f"sysinfo-{tag}-macos-{target}.tar.gz"
        digest = subjects.get(filename)
        if not digest or not SHA256_PATTERN.fullmatch(digest):
            raise ValueError(f"The release attestation is missing a valid digest for {filename}.")
        url = f"https://github.com/{REPO}/releases/download/{tag}/{filename}"
        blocks.append(f'  {selector} do\n    url "{url}"\n    sha256 "{digest}"\n  end')
    architectures = "\n\n".join(blocks)
    return f"""class Sysinfo < Formula
  desc "Live terminal dashboard for system resources and process ownership"
  homepage "https://github.com/{REPO}"
  version "{tag[1:]}"
  license "AGPL-3.0-only"

{architectures}

  depends_on :macos

  def install
    libexec.install "sysinfo", *Dir["sysinfo-runtime-v#{{version}}"]
    bin.install_symlink libexec/"sysinfo"
    prefix.install "LICENSE", "third-party-licenses"
  end

  test do
    assert_equal "sysinfo v#{{version}}", shell_output("#{{bin}}/sysinfo --version").strip
  end
end
"""


def main():
    latest = json.loads(gh("release", "view", "--json", "tagName"))["tagName"]
    proof = json.loads(gh("release", "verify", latest, "--format", "json"))
    candidate = render(latest, proof["verificationResult"]["statement"])
    current = FORMULA.read_text(encoding="utf-8") if FORMULA.is_file() else ""
    old_version = re.search(r'^  version "(\d+)\.(\d+)\.(\d+)"$', current, re.MULTILINE)
    version = tuple(int(part) for part in latest[1:].split("."))
    if old_version and tuple(map(int, old_version.groups())) > version:
        raise SystemExit(f"The latest release {latest} would downgrade the tap.")
    FORMULA.parent.mkdir(parents=True, exist_ok=True)
    FORMULA.write_text(candidate, encoding="utf-8")
    if output := os.environ.get("GITHUB_OUTPUT"):
        with Path(output).open("a", encoding="utf-8") as stream:
            print(f"changed={'true' if candidate != current else 'false'}", file=stream)
            print(f"tag={latest}", file=stream)
    print(f"Verified and rendered Homebrew metadata for {latest}")


if __name__ == "__main__":
    main()
