class Macsm < Formula
  desc "Native C11 MASM/Irvine32-style runner for macOS"
  homepage "https://github.com/jthom2/macsm"
  url "https://github.com/jthom2/macsm/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "dc43a6e36a57daca920969bb62894931c76fa179a22f265931a3308c0e7b015b"
  license "MIT"

  def install
    system "make"
    bin.install "macsm"
    pkgshare.install "examples"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/macsm --help", 1)
  end
end
