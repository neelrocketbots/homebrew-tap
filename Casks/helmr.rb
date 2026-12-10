cask "helmr" do
  version "0.9.2"
  sha256 "de6c8d38c2943ec8d297468f102a0d7f95ab2c113ddc60913a4b5a60758f589c"

  url "https://github.com/neelrocketbots/helmr/releases/download/v#{version}/Helmr-#{version}.dmg"
  name "Helmr"
  desc "Sets up, supervises and repairs GitHub Actions self-hosted runners"
  homepage "https://github.com/neelrocketbots/helmr"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Helmr.app"

  uninstall quit: "app.helmr.Helmr"

  # Only Helmr's own files. The runners themselves (~/.helmr, and their launch agents and logs,
  # which use the actions.runner.* names of GitHub's own runners) are removed from inside Helmr,
  # which also takes them off GitHub.
  zap trash: [
    "~/Library/Application Support/Helmr",
    "~/Library/Caches/app.helmr.Helmr",
    "~/Library/HTTPStorages/app.helmr.Helmr",
    "~/Library/Preferences/app.helmr.Helmr.plist",
  ]

  caveats <<~EOS
    Before uninstalling, remove your runners in Helmr: that takes them off GitHub too.
    Homebrew cannot do that, so a runner left behind stays listed on GitHub as offline.
  EOS
end
