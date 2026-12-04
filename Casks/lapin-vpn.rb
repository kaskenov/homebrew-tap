cask "lapin-vpn" do
  version "0.2.3"
  sha256 "62a121094c5e72c785b9cb48ecf9233ff8df9b23e61cc80fab372770754e61d5"

  url "https://github.com/kaskenov/lapin-vpn/releases/download/v#{version}/lapin-#{version}-macos-universal.zip"
  name "lapin"
  desc "Split-tunnel VPN CLI for openconnect and vpn-slice"
  homepage "https://github.com/kaskenov/lapin-vpn"

  depends_on formula: "openconnect"
  depends_on formula: "vpn-slice"
  depends_on macos: :ventura

  binary "lapin"

  caveats <<~EOS
    lapin is a foreground CLI. Create a profile with `lapin create`,
    then connect with `lapin <profile>` (it calls sudo itself).

    Default tool paths are /opt/homebrew/bin. On Intel or a custom
    Homebrew prefix, set openconnectPath and vpnSlicePath in the profile.
  EOS
end
