class Cranberry < Formula
  desc "BSP tiling window manager for macOS"
  homepage "https://github.com/emreekici3/cranberry"
  version "0.6.4"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/emreekici3/cranberry/releases/download/v0.6.4/cranberry-aarch64-apple-darwin.tar.gz"
    sha256 "91dc20c2d06a5df057be7c604f1b600fae820510e43ed98b1649701211126af2"
  end

  on_intel do
    url "https://github.com/emreekici3/cranberry/releases/download/v0.6.4/cranberry-x86_64-apple-darwin.tar.gz"
    sha256 "e3f979f4707ed0a81dd10aab0e896958dfee5c401a66ef742a2867ae0a5f3e24"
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
