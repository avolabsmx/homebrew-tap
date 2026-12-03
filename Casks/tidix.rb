cask "tidix" do
  version "1.8.0.1058"
  sha256 "247f823212bfdbd1428719742ef1bd0f20a362edf2a265b5652e2ad7e9bb5037"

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
  depends_on macos: :ventura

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
