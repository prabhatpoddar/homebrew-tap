cask "gitswitch" do
  version "1.0.0"
  sha256 "3ddd57ecd8b577ca0eac4a695d4eb94c679380c62d9f777c8a92afb7fb97ff71"

  url "https://github.com/prabhatpoddar/gitSwitch/releases/download/v#{version}/GitSwitcher-v#{version}-arm64.zip"
  name "GitSwitcher"
  desc "Menu bar app to switch Git profiles across GitHub, GitLab, and Bitbucket"
  homepage "https://github.com/prabhatpoddar/gitSwitch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "GitSwitcher.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/GitSwitcher.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/GitSwitcher",
    "~/Library/Preferences/com.gitswitcher.app.plist",
  ]

  caveats <<~EOS
    GitSwitcher is currently ad-hoc signed (not notarized with an Apple Developer ID).
    If macOS Gatekeeper prompts on first launch, run:
      xattr -dr com.apple.quarantine "#{appdir}/GitSwitcher.app"
  EOS
end
