cask "aerospace-patched" do
  version "0.21.3-Beta-dumptree"
  sha256 "35e2054f91efc6c23668198fbf5f4f322e924bb1259e3c942fea57f9e52bdff7"

  url "https://github.com/vsenderov/AeroSpace/releases/download/v#{version}/AeroSpace-v#{version}.zip"
  name "AeroSpace (patched)"
  desc "AeroSpace i3-like tiling window manager, with the dump-tree command"
  homepage "https://github.com/vsenderov/AeroSpace"

  conflicts_with cask: "nikitabobko/tap/aerospace"
  depends_on arch: :arm64
  depends_on macos: :ventura # macOS 13

  postflight_steps do
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{staged_path}}/AeroSpace-v#{version}/bin/aerospace"], must_succeed: false
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{appdir}}/AeroSpace.app"], must_succeed: false
  end

  app "AeroSpace-v#{version}/AeroSpace.app"
  binary "AeroSpace-v#{version}/bin/aerospace"

  binary "AeroSpace-v#{version}/shell-completion/zsh/_aerospace",
         target: "#{HOMEBREW_PREFIX}/share/zsh/site-functions/_aerospace"
  binary "AeroSpace-v#{version}/shell-completion/bash/aerospace",
         target: "#{HOMEBREW_PREFIX}/etc/bash_completion.d/aerospace"
  binary "AeroSpace-v#{version}/shell-completion/fish/aerospace.fish",
         target: "#{HOMEBREW_PREFIX}/share/fish/vendor_completions.d/aerospace.fish"

  Dir["#{staged_path}/AeroSpace-v#{version}/manpage/*"].each { |man| manpage man }

  caveats <<~EOS
    This is AeroSpace built from the dump-tree branch of https://github.com/vsenderov/AeroSpace
    (upstream release plus the read-only `aerospace dump-tree` command), ad-hoc signed, Apple silicon only.
    macOS treats every new build as a new app: after install or update, switch AeroSpace on again in
    System Settings > Privacy & Security > Accessibility (remove the old entry first if it is stuck).
  EOS
end
