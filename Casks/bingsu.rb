cask "bingsu" do
  version "0.1.1"
  sha256 "c3bcf22187409aac7aa8ee524636327b614a096dd77826463dce20c917fabb91"

  url "https://github.com/nrndev/bingsu/releases/download/v#{version}/Bingsu-mac-arm64.dmg"
  name "Bingsu"
  desc "Voice typing, notes and meetings that stay on your computer"
  homepage "https://github.com/nrndev/bingsu"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Bingsu.app"

  # Bingsu isn't code-signed yet, so let it open without the Open Anyway step (the DMG's SHA-256 is checked above).
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Bingsu.app"]
  end
end
