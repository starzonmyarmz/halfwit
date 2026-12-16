cask "halfwit" do
  version "@VERSION@"
  sha256 "@SHA256:halfwit-@VERSION@.zip@"

  url "https://github.com/starzonmyarmz/halfwit/releases/download/v#{version}/halfwit-#{version}.zip"
  name "Halfwit"
  desc "Octave-divider bass layer for guitar: a fake bassist for two-piece bands"
  homepage "https://github.com/starzonmyarmz/halfwit"

  vst3_plugin "macOS/Halfwit.vst3"
  artifact "macOS/Halfwit.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Halfwit.clap"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end
end
