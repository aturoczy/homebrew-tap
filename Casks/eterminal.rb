cask "eterminal" do
  arch arm: "arm64", intel: "x64"

  version "0.2.12"
  sha256 arm:   "5b73b40fedddfec59cc5695b967b6a5b26a8440615974ef7f1b1567c38d72bf2",
         intel: "a61bb8871e90637571da26f0a924b544ab10091816740ab3dd7c376d4a81cb35"

  url "https://downloads.liveora.app/eterminal/#{version}/eterminal-#{version}-osx-#{arch}.tar.gz"
  name "eterminal"
  desc "Sci-fi terminal emulator, system monitor and DevOps HUD"
  homepage "https://liveora.app/eterminal"

  livecheck do
    url "https://downloads.liveora.app/eterminal/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "eterminal.app"
  binary "#{appdir}/eterminal.app/Contents/MacOS/eterminal"

  zap trash: "~/Library/Application Support/eterminal"

  caveats <<~EOS
    eterminal is not notarized by Apple yet, so macOS stops its first start. Allow it once:
      System Settings > Privacy & Security > Open Anyway
  EOS
end
