class LapinVpn < Formula
  desc "Split-tunnel VPN CLI for openconnect and vpn-slice"
  homepage "https://github.com/kaskenov/lapin-vpn"
  url "https://github.com/kaskenov/lapin-vpn/releases/download/v0.2.3/lapin-0.2.3-macos-universal.zip"
  sha256 "62a121094c5e72c785b9cb48ecf9233ff8df9b23e61cc80fab372770754e61d5"
  license "MIT"

  depends_on macos: :ventura
  depends_on "openconnect"
  depends_on "vpn-slice"

  def install
    bin.install "lapin"
  end

  def caveats
    <<~EOS
      lapin is a foreground CLI. Create a profile with `lapin create`,
      then connect with `lapin <profile>` (it calls sudo itself).

      Default tool paths are /opt/homebrew/bin. On Intel or a custom
      Homebrew prefix, set openconnectPath and vpnSlicePath in the profile.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lapin --version")
  end
end
