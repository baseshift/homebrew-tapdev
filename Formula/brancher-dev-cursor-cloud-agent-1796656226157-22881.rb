class BrancherDevCursorCloudAgent179665622615722881 < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/cursor-cloud-agent-1796656226157-22881/brancher-1.2.4-dev.3490-5f371543bf82-darwin-arm64"
  version "1.2.4.3490"
  sha256 "1e5f3ca071e180b2cf0c194e3530efd7ac03348611154d94e3ee3662b5088f45"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3490-5f371543bf82-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3490-5f371543bf82", shell_output("#{bin}/brancher version")
  end
end
