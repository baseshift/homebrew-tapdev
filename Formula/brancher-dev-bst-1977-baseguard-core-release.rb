class BrancherDevBst1977BaseguardCoreRelease < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-1977-baseguard-core-release/brancher-1.2.4-dev.3761-76775131841a-darwin-arm64"
  version "1.2.4.3761"
  sha256 "1f4e4a1f27f4152c81f4d064cc1d3a553b9eaf72f17eff5f28d3206398b3c271"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3761-76775131841a-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3761-76775131841a", shell_output("#{bin}/brancher version")
  end
end
