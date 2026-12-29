# Written by scripts/homebrew.sh in https://github.com/ack3rs/ackyDevelop for each release; don't edit by hand.
cask "ackydevelop" do
  version "1.0.6"
  sha256 "0553ec4a3b38dfb327f3879925563e4eeaf8a6a3859721add8d1781879304d27"

  url "https://github.com/ack3rs/ackyDevelop/releases/download/v#{version}/ackyDevelop-#{version}-macos-arm64.zip"
  name "ackyDevelop"
  desc "Native code editor for Go, HTML and HTMX, with Git and a terminal"
  homepage "https://github.com/ack3rs/ackyDevelop"

  # Apple silicon only: the AI features won't run on Intel Macs.
  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "ackyDevelop.app"

  # Not notarised by Apple yet: without this, Gatekeeper won't open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ackyDevelop.app"]
  end

  zap trash: "~/Library/Application Support/ackyDevelop"

  caveats <<~EOS
    This build of ackyDevelop isn't notarised by Apple yet, so the cask
    took macOS's quarantine flag off it to let it open.
  EOS
end
