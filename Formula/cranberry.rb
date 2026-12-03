class Cranberry < Formula
  desc "BSP tiling window manager for macOS"
  homepage "https://github.com/emreekici3/cranberry"
  version "0.6.5"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/emreekici3/cranberry/releases/download/v0.6.5/cranberry-aarch64-apple-darwin.tar.gz"
    sha256 "9ec00b4f2c3ab1720f1e9fd74ecdaf707d0e6750c78bad463449d70d5b87c1f1"
  end

  on_intel do
    url "https://github.com/emreekici3/cranberry/releases/download/v0.6.5/cranberry-x86_64-apple-darwin.tar.gz"
    sha256 "cfd3a680149e94dac243cdd8cb100aa27127276bc79ba50a19a6f69a33e0831c"
  end

  def install
    bin.install "cberry"
    pkgshare.install "cberryrc"
  end

  def caveats
    <<~EOS
      Copy the example config, then start the service:
        mkdir -p ~/.config/cranberry
        cp #{opt_pkgshare}/cberryrc ~/.config/cranberry/cberryrc
        cberry install
        cberry start

      Enable cberry under System Settings > Privacy & Security > Accessibility.
    EOS
  end

  test do
    assert_match "cberry", shell_output("#{bin}/cberry --help")
  end
end
