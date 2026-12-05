cask "lapin-vpn" do
  version "0.7.2"
  sha256 "dcb3b0afb1a6c88cd5b140a2641a7b470bf0ce7a05b0e991e9409d14dbfbcdb5"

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
