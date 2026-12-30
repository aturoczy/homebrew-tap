cask "eterminal" do
  arch arm: "arm64", intel: "x64"

  version "0.2.10"
  sha256 arm:   "3e6ec0e796943fd50fee9dc14e4ba72bdaa21fac8f340c730e80c221e743110a",
         intel: "2e3fb71faf8cd6911f74946f98f7d91b9a65c17ee40663a218516734abeb6ed8"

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
