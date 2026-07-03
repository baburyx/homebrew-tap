class Lazyprd < Formula
  desc "Keyboard-driven TUI for browsing local /to-prd Markdown PRDs"
  homepage "https://github.com/baburyx/lazyprd"
  url "https://github.com/baburyx/lazyprd/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "6c5d91fda3ff5525df88f1edbf759102113f7642595305a8d598965aaeeeb7cd"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    system "#{bin}/lazyprd", "--help"
  end
end
