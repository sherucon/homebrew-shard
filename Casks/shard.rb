cask "shard" do
  version "0.1.0"
  sha256 "1ad89bb3a7e7b1011092a0b74e14e8d9a3afba07f8c7f9280d4e15779e6a791e"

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
