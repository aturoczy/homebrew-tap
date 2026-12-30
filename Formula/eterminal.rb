# Linux only: on macOS use the cask (brew install --cask eterminal).
class Eterminal < Formula
  desc "Sci-fi terminal emulator, system monitor and DevOps HUD"
  homepage "https://liveora.app/eterminal"
  version "0.2.9"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://downloads.liveora.app/eterminal/#{version}/eterminal-#{version}-linux-x64.tar.gz"
      sha256 "293812bed0d24f064ddd6742849fd7337cd99b0f435e7de15345471300cc1fb7"
    end
    on_arm do
      url "https://downloads.liveora.app/eterminal/#{version}/eterminal-#{version}-linux-arm64.tar.gz"
      sha256 "ec3284895beb00ee8328b1d1b71d20b62bf9056b2bbee3fbe78a22d9acc93131"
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
