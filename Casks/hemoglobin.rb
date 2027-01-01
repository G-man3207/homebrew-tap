cask "hemoglobin" do
  version "0.10.2"
  sha256 "0c0705b1759b1c2501b53df867d6aab68cac00d1d23ed111c7ab87acb2df2e51"

  url "https://github.com/G-man3207/Hemoglobin/releases/download/v#{version}/Hemoglobin-macos-arm64.zip"
  name "Hemoglobin"
  desc "Web browser written from scratch, for people and for agents that test web apps"
  homepage "https://hemoglobin.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Hemoglobin.app"
  binary "#{appdir}/Hemoglobin.app/Contents/MacOS/hemo"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Hemoglobin.app"]
  end

  uninstall quit: "io.hemoglobin.hemo"

  zap trash: [
    "~/.config/hemo",
    "~/Library/Application Support/hemo",
    "~/Library/Caches/hemo",
    "~/Library/Preferences/io.hemoglobin.hemo.plist",
  ]

  caveats <<~EOS
    Hemoglobin is signed only by itself, not with a paid certificate from Apple, and
    macOS doesn't open such apps when they are marked as downloaded. This cask takes
    that mark away (com.apple.quarantine), as the installer on hemoglobin.io never sets it.
  EOS
end
