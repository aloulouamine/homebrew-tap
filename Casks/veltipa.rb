cask "veltipa" do
  version "0.6.0"
  sha256 "21a6937bec5da8b5e0e5d4598f7aac813f6ebb4cfb0a32618f45f43cc394e203"

  url "https://github.com/aloulouamine/veltipa/releases/download/v#{version}/Veltipa-#{version}.dmg"
  name "Veltipa"
  desc "Encrypted clipboard history manager"
  homepage "https://github.com/aloulouamine/veltipa"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Veltipa.app"

  uninstall quit: "com.amine.veltipa"

  zap trash: [
    "~/Library/Application Support/com.amine.copyq-rs",
    "~/Library/Logs/veltipa",
  ]

  caveats <<~EOS
    Veltipa is not notarized by Apple yet, so macOS blocks its first launch.
    To allow it, open System Settings > Privacy & Security and click "Open Anyway".

    To paste directly into the previous app, allow Veltipa in
    System Settings > Privacy & Security > Accessibility.
  EOS
end
