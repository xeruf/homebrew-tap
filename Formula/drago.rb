class Drago < Formula
  desc "Drag and drop files out of the macOS terminal (native dragon/ripdrag alternative)"
  homepage "https://github.com/xeruf/drago"
  url "https://github.com/xeruf/drago/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "9b6717f26af72dc85622f94cf6213f3bae6f185abee35f6fbddc0fbad3e81b9a"
  license "GPL-3.0-only"
  head "https://github.com/xeruf/drago.git", branch: "main"

  depends_on xcode: ["14.0", :build]
  depends_on :macos

  def install
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/drago --version")
    assert_match "no such file", shell_output("#{bin}/drago /nonexistent 2>&1", 1)
  end
end
