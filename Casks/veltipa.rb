cask "veltipa" do
  version "0.7.0"
  sha256 "5a939b97d72f825a4a7d7232d7ab6d14d93f83d4651bbed2012a3f58a92fc49b"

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
