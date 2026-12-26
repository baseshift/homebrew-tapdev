class BrancherDevRepserverDisableSshHomeByDefault < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/repserver-disable-ssh-home-by-default/brancher-1.2.4-dev.3712-8c571b273671-darwin-arm64"
  version "1.2.4.3712"
  sha256 "45e93d1fc9f1c1cb8bfaff897d171572d7cd7d73d259d7e5f6e949fc5d4a98ce"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3712-8c571b273671-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3712-8c571b273671", shell_output("#{bin}/brancher version")
  end
end
