class LapinVpn < Formula
  desc "Split-tunnel VPN CLI for openconnect and vpn-slice"
  homepage "https://github.com/kaskenov/lapin-vpn"
  url "https://github.com/kaskenov/lapin-vpn/archive/refs/tags/v0.2.2.tar.gz"
  sha256 "a021f9be3b3834d729c58b193dae9f13474a6a48e52d623a6347a9afb5974aa6"
  license "MIT"

  depends_on xcode: ["15.0", :build]
  depends_on macos: :ventura
  depends_on "openconnect"
  depends_on "vpn-slice"

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release"
    bin_dir = Utils.safe_popen_read(
      "swift", "build", "--disable-sandbox", "--configuration", "release", "--show-bin-path"
    ).strip
    bin.install "#{bin_dir}/lapin"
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
