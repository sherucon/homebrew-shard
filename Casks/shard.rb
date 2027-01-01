cask "shard" do
  version "0.1.4"
  sha256 "962b9ef0df38240b2e6bfc213f677d0194b5d1c9bd075730cf91b8d1225fed89"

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
