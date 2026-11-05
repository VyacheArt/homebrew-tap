cask "web-artisan-pro@beta" do
  arch arm: "arm64", intel: "x64"

  version "2.1.0-beta.1"
  sha256 arm:   "5001b535dac4d9eb01a2ca6d225c26611f173fdd1f5377e6e4ece3e059317d06",
         intel: "2fe84194a10e65375b2330f9a771c91abde81edd3076c668f3b06aed2fb6c874"

  url "https://cdn.web-artisan.pro/releases/#{version}/web-artisan-pro-#{version}-macos-#{arch}.dmg"
  name "Web Artisan Pro"
  desc "Offline developer tools: converters, encoders and generators"
  homepage "https://web-artisan.pro/"

  auto_updates true
  conflicts_with cask: "web-artisan-pro"
  depends_on macos: :ventura

  app "Web Artisan Pro.app"

  zap trash: [
    "~/Library/Application Support/pro.web-artisan",
    "~/Library/Caches/velopack/pro.web-artisan",
    "~/Library/Logs/velopack_pro.web-artisan.log",
    "~/Library/Preferences/pro.web-artisan.plist",
  ]
end
