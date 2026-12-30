# Linux only: on macOS use the cask (brew install --cask eterminal).
class Eterminal < Formula
  desc "Sci-fi terminal emulator, system monitor and DevOps HUD"
  homepage "https://liveora.app/eterminal"
  version "0.2.10"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://downloads.liveora.app/eterminal/#{version}/eterminal-#{version}-linux-x64.tar.gz"
      sha256 "ac7e01d6fe87084ae21b4d047f70ee5b20ef7e9ac1e5cff450b3fcde57543e59"
    end
    on_arm do
      url "https://downloads.liveora.app/eterminal/#{version}/eterminal-#{version}-linux-arm64.tar.gz"
      sha256 "1a31e32e885f5aaed91779eca0a7d7426a78271d50d199b72a42e9b062754511"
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
