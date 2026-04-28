class MdTui < Formula
  desc "Terminal markdown viewer with vim-like navigation"
  homepage "https://github.com/henriklovhaug/md-tui"
  url "https://github.com/henriklovhaug/md-tui/releases/download/v0.9.5/source.tar.gz"
  sha256 "3f9938796a1922f0f643783e0e6eae4f577e356c7e1fd3e4d25b905319ccb912"
  license "AGPL-3.0-or-later"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdt --version")
  end
end
