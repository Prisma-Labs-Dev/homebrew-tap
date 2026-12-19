cask "my-wispr" do
  version "0.3.0"
  sha256 "e2d5daeeba0f0b68775d6b9698082bc534e537577861d2bce103ba5edcbe9756"

  url "https://github.com/Prisma-Labs-Dev/homebrew-tap/releases/download/my-wispr-v#{version}/my-wispr-mac.zip"
  name "My Wispr"
  desc "Local voice dictation for Apple Silicon"
  homepage "https://github.com/Prisma-Labs-Dev/homebrew-tap#my-wispr"

  livecheck do
    url :url
    regex(/^my-wispr-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on formula: "ffmpeg"
  depends_on formula: "uv"
  depends_on macos: :sonoma

  app "My Wispr.app"

  uninstall launchctl: "nl.ah.my-wispr-daemon",
            quit:      "nl.ah.my-wispr",
            delete:    "~/Library/LaunchAgents/nl.ah.my-wispr-daemon.plist"

  zap trash: [
    "~/Library/Application Support/MyWispr/runtime",
    "~/Library/Logs/my-wispr-daemon.log",
    "~/Library/Preferences/nl.ah.my-wispr.plist",
  ]

  caveats <<~EOS
    Open My Wispr to download the local speech model and set up dictation.
    Grant Microphone and Accessibility, then hold Right Option to speak.
    My Wispr imports available Wispr Flow recordings and dictionary entries locally.
  EOS
end
