class Lastingfm < Formula
  desc "Lightweight Last.fm scrobbler daemon for Apple Music"
  homepage "https://github.com/rogeriopvl/lasting.fm"
  url "https://github.com/rogeriopvl/lasting.fm/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "1d5657985a89fc9cd75973ae275d6ca3378ba8ebdc7669376f7702af25cbcbbf"
  license "MIT"
  head "https://github.com/rogeriopvl/lasting.fm.git", branch: "main"

  bottle do
    root_url "https://github.com/rogeriopvl/homebrew-tap/releases/download/lastingfm-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "24082e96e83a19aba5ec0f92be0a7e5c9bd98ab5717811e5b277fa0bd5272dd8"
  end

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  # No `service` block on purpose: `lastingfm install` writes its own LaunchAgent,
  # and a second one from `brew services` would run alongside it.
  def caveats
    <<~EOS
      To start scrobbling, now and at every login:
        lastingfm auth
        lastingfm install

      After `brew upgrade lastingfm`, run `lastingfm install` again so the
      background agent restarts with the new version.

      Do not use `brew services` with lastingfm.
    EOS
  end

  test do
    # A HEAD build's version is HEAD-<sha>, so only a stable build can match it.
    assert_match(build.stable? ? version.to_s : "lastingfm", shell_output("#{bin}/lastingfm --version"))
    assert_match "lastingfm", shell_output("#{bin}/lastingfm --help")
  end
end
