# Written by scripts/homebrew.sh in https://github.com/ack3rs/ackyDevelop for each release; don't edit by hand.
cask "ackydevelop" do
  version "1.0.2"
  sha256 "790c92f10a871f9c5278e5dfde417fb2b799f9da0bb0bb55cfb8589ba21b5881"

  url "https://github.com/ack3rs/ackyDevelop/releases/download/v#{version}/ackyDevelop-#{version}-macos-arm64.zip"
  name "ackyDevelop"
  desc "Native code editor for Go, HTML and HTMX, with Git and a terminal"
  homepage "https://github.com/ack3rs/ackyDevelop"

  # Apple silicon only: the AI features won't run on Intel Macs.
  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "ackyDevelop.app"

  # Not notarised by Apple yet: without this, Gatekeeper won't open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/ackyDevelop.app"]
  end

  caveats <<~EOS
    This build of ackyDevelop isn't notarised by Apple yet, so the cask
    took macOS's quarantine flag off it to let it open.
  EOS

  zap trash: [
    "~/Library/Application Support/ackyDevelop",
  ]
end
