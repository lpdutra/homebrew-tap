cask "garimpo" do
  version "2.3.0"
  sha256 "3c47d4f0479b50907f4e5f63b3a6bb2e8753fead5ba6945dec9fe15419e49518"

  url "https://github.com/lpdutra/Garimpo_Search_Tool/releases/download/v#{version}/Garimpo-#{version}-macos-arm64.zip"
  name "Garimpo"
  desc "Fast, light file search and replace"
  homepage "https://github.com/lpdutra/Garimpo_Search_Tool"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Garimpo.app"
  binary "#{appdir}/Garimpo.app/Contents/Helpers/garimpo"

  # The app is signed ad hoc and not notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Garimpo.app"],
        writable_paths: ["{{appdir}}/Garimpo.app"]
  end

  zap trash: [
    "~/Library/Application Support/Garimpo",
    "~/Library/Preferences/com.lucasdutra.garimpo.plist",
  ]
end
