class Codeclean < Formula
  desc "Interactive CLI for reclaiming disk space from reproducible code build artifacts"
  homepage "https://github.com/zm2529/BuildCleaner"
  url "https://github.com/zm2529/BuildCleaner/releases/download/v0.1.0/buildcleaner_0.1.0_darwin_arm64.tar.gz"
  sha256 "033c0d9697980601ae8a5746d78357c4117ec392914de9b161b0df94c8a20295"
  license "MIT"

  def install
    bin.install "buildcleaner"
  end

  test do
    assert_match "BuildCleaner", shell_output("#{bin}/buildcleaner doctor")
  end
end
