class BrancherDevBst2128BaseguardSafeguards < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2128-baseguard-safeguards/brancher-1.2.5-dev.3790-2b7d3c23c4ce-darwin-arm64"
  version "1.2.5.3790"
  sha256 "65ea3274971772d712b24392afbc05530ae12e6b3985b0b14569d58ed05aa560"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.5-dev.3790-2b7d3c23c4ce-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.5-dev.3790-2b7d3c23c4ce", shell_output("#{bin}/brancher version")
  end
end
