cask "garimpo" do
  version "2.3.2"
  sha256 "ccb148f3710acf377484366cd0789c8b494e13a6c0dcade4b38cbd49516506b2"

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
