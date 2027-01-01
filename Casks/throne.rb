cask "throne" do
  arch arm: "arm64", intel: "amd64"

  version "1.5.1"
  sha256 arm:   "9c0d7ecf67ee9b5f9f6d389c7a27aa293629b2bcab9881b7d3a88cc24c832371",
         intel: "b39e8d63e504276eac6dabb21f61aa2e1dcac1a694d4f551978d50e46f65cfaf"

  url "https://github.com/throneproj/Throne/releases/download/#{version}/Throne-#{version}-macos-#{arch}.zip"
  name "Throne"
  desc "Cross-platform GUI proxy utility powered by sing-box"
  homepage "https://github.com/throneproj/Throne"

  depends_on macos: :big_sur

  app "Throne/Throne.app"

  # Releases are ad-hoc signed, not notarized, so Gatekeeper refuses a quarantined first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Throne.app"],
        print_stderr: false
  end

  zap trash: "~/Library/Preferences/Throne"

  caveats <<~EOS
    Throne is not notarized by Apple. This cask removes the quarantine attribute
    from #{appdir}/Throne.app so that it opens without a Gatekeeper prompt.

    Tun mode asks for your password to make ThroneCore setuid root. Each upgrade
    replaces the app, so Throne asks again after it.
  EOS
end
