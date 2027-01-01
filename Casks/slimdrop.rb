cask "slimdrop" do
  version "1.0.0"
  sha256 "6bfbdebdeb845774e3a052802994f3cc6529788731637fd1c1a37fa7b91ce4df"

  url "https://github.com/harsharay/slimdrop/releases/download/v#{version}/SlimDrop.zip"
  name "SlimDrop"
  desc "Native macOS media & PDF optimizer with a customizable drag-to-show drop zone"
  homepage "https://github.com/harsharay/slimdrop"

  depends_on macos: ">= :sonoma"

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
    If macOS blocks the first launch, run once:
      xattr -dr com.apple.quarantine /Applications/SlimDrop.app
    (or approve it under System Settings → Privacy & Security → Open Anyway).

    Optional CLI boosters can be installed in 1 click inside:
      SlimDrop → Settings → Engines & Tools
  EOS
end
