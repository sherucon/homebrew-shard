cask "shard" do
  version "0.1.0"
  sha256 "76ac2e9a10a00c243abdc77e34d2c62f4fadeebcb9866bdb1bd5b8476e0738e8"

  url "https://github.com/sherucon/Shard/releases/download/app-v#{version}/Shard-#{version}-arm64.dmg"
  name "Shard"
  desc "Run Windows games on macOS with a FitGirl repack importer"
  homepage "https://github.com/sherucon/Shard"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Shard.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Shard.app"]
  end
end
