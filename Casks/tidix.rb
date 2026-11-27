cask "tidix" do
  version "1.7.0.1025"
  sha256 "3c979ea7ebf1886b770656ca0eee73b359b3ceb3c2c1486793c4aea313ab9335"

  url "https://downloads.tidix.app/Tidix-#{version}.dmg"
  name "Tidix"
  desc "System monitor"
  homepage "https://tidix.app/"

  livecheck do
    url "https://downloads.tidix.app/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Tidix.app"

  uninstall launchctl: "com.avolabs.tidix.helper",
            delete:    [
              "/Library/LaunchDaemons/com.avolabs.tidix.helper.plist",
              "/Library/PrivilegedHelperTools/com.avolabs.tidix.helper",
            ]

  zap trash: [
    "~/Library/Application Support/Tidix",
    "~/Library/Caches/com.avolabs.tidix",
    "~/Library/HTTPStorages/com.avolabs.tidix",
    "~/Library/Preferences/com.avolabs.tidix.plist",
  ]
end
