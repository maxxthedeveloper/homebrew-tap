cask "focuh" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.2"
  sha256 arm:   "3deb2efffc6b3a03effcb08a8478c4e18c4ffb06ed0280edd191e5a1274eed19",
         intel: "c4320ef81e1fff53ecb6fa25e793e3c9c0cf5c374c3ddf88a5c939e943314907"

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

