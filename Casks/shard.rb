cask "shard" do
  version "0.1.2"
  sha256 "73e6308370396d952fd4eee4c5a4c36d5af01652833e470b64bf979601fb8a0c"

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
