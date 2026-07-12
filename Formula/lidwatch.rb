class Lidwatch < Formula
  desc "Sleeps a MacBook when its lid closes while docked"
  homepage "https://github.com/KristijanKocev/lidwatch"
  url "https://github.com/KristijanKocev/lidwatch/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "afaae504e0464f748571179d011f3c89d6531893c75ad1cf1b8e4ed8545c2e99"
  license "MIT"

  depends_on :macos

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/LidWatch"
  end

  service do
    run opt_bin/"LidWatch"
    keep_alive true
    log_path var/"log/lidwatch.log"
    error_log_path var/"log/lidwatch.error.log"
  end

  test do
    assert_predicate bin/"LidWatch", :executable?
  end
end
