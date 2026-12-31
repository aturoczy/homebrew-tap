# Linux only: on macOS use the cask (brew install --cask eterminal).
class Eterminal < Formula
  desc "Sci-fi terminal emulator, system monitor and DevOps HUD"
  homepage "https://liveora.app/eterminal"
  version "0.2.11"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://downloads.liveora.app/eterminal/#{version}/eterminal-#{version}-linux-x64.tar.gz"
      sha256 "40d3f7b1770c9ca746d12d9ac96d6ce4335b4d8fceb26d7e144610958c589bec"
    end
    on_arm do
      url "https://downloads.liveora.app/eterminal/#{version}/eterminal-#{version}-linux-arm64.tar.gz"
      sha256 "fdc2e57c2f7734588bc39605f98115519cfbbe6a5862fbcb2c4c8d5a2a608133"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"eterminal"
  end

  def caveats
    <<~EOS
      eterminal draws its window with WebKitGTK. If it does not start, install it:
        Debian/Ubuntu:  sudo apt install libwebkit2gtk-4.1-0
        Fedora:         sudo dnf install webkit2gtk4.1
        Arch:           sudo pacman -S webkit2gtk-4.1
    EOS
  end

  test do
    assert_predicate libexec/"eterminal", :executable?
  end
end
