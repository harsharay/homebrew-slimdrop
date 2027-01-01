cask "slimdrop" do
  version "2.0.0"
  sha256 "e044a94f358e0410664712ff927a794ad12244d60d913d36277c45a7e2e1ff06"

  url "https://github.com/harsharay/slimdrop/releases/download/v#{version}/SlimDrop.zip"
  name "SlimDrop"
  desc "Native macOS media & PDF optimizer with a customizable drag-to-show drop zone"
  homepage "https://github.com/harsharay/slimdrop"

  depends_on macos: :sonoma

  # Uncomment if you want Homebrew to install all optional CLI boosters automatically:
  # depends_on formula: [
  #   "ffmpeg", "oxipng", "pngquant", "jpegoptim",
  #   "webp", "gifsicle", "ghostscript", "qpdf", "exiftool"
  # ]

  app "SlimDrop.app"

  zap trash: [
    "~/Library/Application Support/SlimDrop",
  ]

  caveats <<~EOS
    SlimDrop is ad-hoc signed (not notarized with a paid Apple Developer account).
    On first launch, approve it once (no Terminal needed):
      1. Open SlimDrop once, then click Done on the alert.
      2. Go to System Settings → Privacy & Security → Open Anyway.
      3. Confirm with Touch ID or your password.

    Or, from Terminal:
      xattr -dr com.apple.quarantine /Applications/SlimDrop.app

    Optional CLI boosters (ffmpeg, oxipng, pngquant, etc.) can be installed in 1 click inside:
      SlimDrop → Settings → Engines & Tools
  EOS
end
