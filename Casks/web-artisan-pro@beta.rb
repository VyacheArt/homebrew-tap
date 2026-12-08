cask "web-artisan-pro@beta" do
  arch arm: "arm64", intel: "x64"

  version "2.1.0-beta.2"
  sha256 arm:   "bb7f40b3bace3dd8935c6c9e5acdd394cad47cd3871a2bd818eb358ad9bd94da",
         intel: "7e27fc416b065566e16d7963c31a69eee9d05d350541bcf16fbf33253f32ef4f"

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
