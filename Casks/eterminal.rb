cask "eterminal" do
  arch arm: "arm64", intel: "x64"

  version "0.2.11"
  sha256 arm:   "65e039e70e5b2bab205b089ea50d15505e303f4e256e7f072d8eba4bef56c926",
         intel: "5d305862ec32d0889c0aa91c26f068716414c9a095555675fea3197a31c348b1"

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
