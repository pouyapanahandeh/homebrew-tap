class Dara < Formula
  desc "Fast, secure, modular terminal shell and theme framework for humans and AI agents"
  homepage "https://github.com/pouyapanahandeh/dara"
  url "https://github.com/pouyapanahandeh/dara/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "5e2686a05b0b0c7cc9d3bb9ecff3b896a830556f9f4117bdfd1f75dc192113a2"
  license "MIT"
  head "https://github.com/pouyapanahandeh/dara.git", branch: "main"

  depends_on "sqlite"

  def install
    system "make", "CXX=#{ENV.cxx}", "all"
    bin.install "build/dara"
    (share/"dara").install "builtins"
  end

  test do
    output = shell_output("#{bin}/dara doctor --json")
    assert_match '"version":"0.1.0"', output
    assert_match '"history_db_open":true', output
  end
end
