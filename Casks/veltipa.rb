cask "veltipa" do
  version "0.5.0"
  sha256 "5f798d576be0f9399dc9c8e90797cf210381b661684851ca792dace3b1908542"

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
