cask "lapin-vpn" do
  version "0.7.0"
  sha256 "6dd6b7defd2c51f4564763f7018862875baa582cd99ad9585f524320065df970"

  url "https://github.com/kaskenov/lapin-vpn/releases/download/v#{version}/lapin-#{version}-macos-universal.zip"
  name "lapin"
  desc "Split-tunnel VPN CLI for openconnect and vpn-slice"
  homepage "https://github.com/kaskenov/lapin-vpn"

  depends_on formula: "openconnect"
  depends_on formula: "vpn-slice"
  depends_on macos: :ventura

  binary "lapin"
  bash_completion "completions/lapin.bash"
  zsh_completion "completions/_lapin"
  fish_completion "completions/lapin.fish"

  caveats <<~EOS
    Create a profile with `lapin create`, then connect with `lapin <profile>`
    (it calls sudo itself), or `lapin up <profile> -d` to keep it running in
    the background.

    SwiftBar/xbar plugin: #{staged_path}/integrations/swiftbar/lapin.30s.sh
  EOS
end
