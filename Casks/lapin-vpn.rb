cask "lapin-vpn" do
  version "0.9.3"
  sha256 "2ab3b2d1aaba527a8daf9488ae71537382cfb7207d4ddab32748a38bb11eab33"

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
  EOS
end
