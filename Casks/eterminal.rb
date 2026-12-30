cask "eterminal" do
  arch arm: "arm64", intel: "x64"

  version "0.2.9"
  sha256 arm:   "13648fb3a5b284d36c66bda894630c12efebecc60c1783dea313022426d67551",
         intel: "eb6076d307aaa3cba7b2ab64d125b1efa72f9ec97585acdbc4c1fce1f743096e"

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
