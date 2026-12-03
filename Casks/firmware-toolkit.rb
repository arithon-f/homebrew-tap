cask "firmware-toolkit" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.0"
  sha256 arm:   "f1de1c635616a8ef54b9546497cb88737a484119c4cf60e912337ff6e2963f03",
         intel: "74fe6d425e0709fb9dcdc51d729372dae17ecf0e483cc1f01da4115e4be2d10b"

  url "https://github.com/arithon-f/8bitdo-ultimate-2c-toolkit/releases/download/v#{version}/firmware-toolkit-#{version}-macos-#{arch}.zip"
  name "Firmware Toolkit"
  desc "Back up, patch and repair the 8BitDo Ultimate 2C Wireless and its 2.4 GHz dongle"
  homepage "https://github.com/arithon-f/8bitdo-ultimate-2c-toolkit"

  depends_on macos: :ventura

  app "Firmware Toolkit.app"

  zap trash: [
    "~/Library/Caches/org.u2c-customfw.app",
    "~/Library/Preferences/org.u2c-customfw.app.plist",
    "~/Library/Saved Application State/org.u2c-customfw.app.savedState",
    "~/Library/WebKit/org.u2c-customfw.app",
  ]
end
