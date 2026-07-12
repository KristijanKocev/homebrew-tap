class Lidwatch < Formula
  desc "Sleeps a MacBook when its lid closes while docked"
  homepage "https://github.com/KristijanKocev/lidwatch"
  url "https://github.com/KristijanKocev/lidwatch/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "3cab8a987a8cf6686949bb02a2fb5a44c9a27e62a0ca0ba30151fac8b8be0df9"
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
