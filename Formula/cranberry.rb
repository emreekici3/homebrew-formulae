class Cranberry < Formula
  desc "BSP tiling window manager for macOS"
  homepage "https://github.com/emreekici3/cranberry"
  version "0.6.3"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/emreekici3/cranberry/releases/download/v0.6.3/cranberry-aarch64-apple-darwin.tar.gz"
    sha256 "25fe4fa6abeb5030cf3f055460cab3ebe46dbc2a3633034d01f367a099ef6a24"
  end

  on_intel do
    url "https://github.com/emreekici3/cranberry/releases/download/v0.6.3/cranberry-x86_64-apple-darwin.tar.gz"
    sha256 "a129deaa6918458750a5827bf0586881a49f668d6e2d61ec1b9cdc2fe8a829a1"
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
