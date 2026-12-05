cask "lapin-vpn" do
  version "0.4.0"
  sha256 "b527a38d00085df621617ecd843bcaa1a33330e92fbfcef271004cc0cc913f43"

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
    lapin is a foreground CLI. Create a profile with `lapin create`,
    then connect with `lapin <profile>` (it calls sudo itself).

    Default tool paths are /opt/homebrew/bin. On Intel or a custom
    Homebrew prefix, set openconnectPath and vpnSlicePath in the profile.
  EOS
end
