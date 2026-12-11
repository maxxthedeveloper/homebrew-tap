cask "focuh" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.0"
  sha256 arm:   "7aea6aa89338937f2fc94d246d6a4f50976185e04da0157b5372cd676b6dcd88",
         intel: "0a80b9410850aa40d42944963f81b7df21624230364f1a2159044f77e242b8fc"

  url "https://github.com/maxxthedeveloper/focuh-releases/releases/download/v#{version}/Focuh_#{version}_#{arch}.dmg"
  name "Focuh"
  desc "Focus timer with system-wide website and app blocking"
  homepage "https://www.focuh.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :big_sur

  app "Focuh.app"

  uninstall quit: "com.focuh.app"

  zap trash: [
    "~/Library/Application Support/com.focuh.app",
    "~/Library/Caches/com.focuh.app",
    "~/Library/HTTPStorages/com.focuh.app.binarycookies",
    "~/Library/Logs/com.focuh.app",
    "~/Library/Preferences/com.focuh.app.plist",
    "~/Library/WebKit/com.focuh.app",
  ]
end

