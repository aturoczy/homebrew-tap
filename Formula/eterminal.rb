# Linux only: on macOS use the cask (brew install --cask eterminal).
class Eterminal < Formula
  desc "Sci-fi terminal emulator, system monitor and DevOps HUD"
  homepage "https://liveora.app/eterminal"
  version "0.2.12"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://downloads.liveora.app/eterminal/#{version}/eterminal-#{version}-linux-x64.tar.gz"
      sha256 "2ca6cda4ec3e768e3c7620eecf648cebcb5c284b7912cd3e4ad6c1ee29c5f51a"
    end
    on_arm do
      url "https://downloads.liveora.app/eterminal/#{version}/eterminal-#{version}-linux-arm64.tar.gz"
      sha256 "4f041481e1a28436b50529dfad06ddc36484e1690d0c2aec079751b14176b739"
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
