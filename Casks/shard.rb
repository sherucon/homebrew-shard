cask "shard" do
  version "0.1.3"
  sha256 "69a5fc9599b888712c68a5ce31d48bc815b4770bca4d0caeea071323c9828b94"

  url "https://github.com/sherucon/Shard/releases/download/app-v#{version}/Shard-#{version}-arm64.dmg"
  name "Shard"
  desc "Run Windows games on macOS with a FitGirl repack importer"
  homepage "https://github.com/sherucon/Shard"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Shard.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "/Applications/Shard.app"]
  end
end
