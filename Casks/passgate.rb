# Homebrew cask for the applab-nl/homebrew-tap tap (Casks/passgate.rb there).
# After a release, update version and sha256 (release.sh prints the sha256).
cask "passgate" do
  version "0.1.0"
  sha256 "a4dcbb91864e150160d94b26e1aec314fe43194ef5d39464725bf94a422508f1"

  url "https://github.com/applab-nl/passgate/releases/download/v#{version}/Passgate-#{version}.zip"
  name "Passgate"
  desc "Touch ID gated command-line client for Proton Pass (unofficial)"
  homepage "https://github.com/applab-nl/passgate"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "Passgate.app"

  # pgate goes to /usr/local/bin owned by root, NOT to Homebrew's bin: that
  # directory is writable by the user, so an agent could swap in a fake pgate
  # that your scripts would then call. This step asks for your password.
  postflight do
    system_command "/bin/mkdir", args: ["-p", "/usr/local/bin"], sudo: true
    system_command "/usr/bin/install",
                   args: ["-m", "0755", "-o", "root", "-g", "wheel", "#{staged_path}/pgate", "/usr/local/bin/pgate"],
                   sudo: true
    # The background agent is registered by the app itself (SMAppService),
    # so macOS attributes it to Passgate in Login Items & Extensions.
    system_command "#{appdir}/Passgate.app/Contents/MacOS/pgated",
                   args: ["--register"],
                   must_succeed: false
  end

  uninstall_preflight do
    system_command "#{appdir}/Passgate.app/Contents/MacOS/pgated",
                   args: ["--unregister"],
                   must_succeed: false
  end

  uninstall delete: "/usr/local/bin/pgate"

  zap trash: "~/Library/Application Support/Passgate"

  caveats <<~EOS
    pgate is installed to /usr/local/bin (owned by root), so make sure that
    directory is on your PATH.

    Run `pgate status`, then `pgate login`. Trust the Touch ID dialog, not the
    terminal. Passgate is unofficial and not affiliated with Proton AG.
  EOS
end
