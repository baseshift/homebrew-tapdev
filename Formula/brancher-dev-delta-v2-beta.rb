class BrancherDevDeltaV2Beta < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/delta-v2-beta/brancher-1.2.4-dev.3444-d356d354d171-darwin-arm64"
  version "1.2.4.3444"
  sha256 "f0af1d5f7a9e33cf3b054fc56af6f2106b72cccfe3641ce0b1700543663c5ee8"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3444-d356d354d171-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3444-d356d354d171", shell_output("#{bin}/brancher version")
  end
end
