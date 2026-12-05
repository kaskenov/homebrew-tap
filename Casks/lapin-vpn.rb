cask "lapin-vpn" do
  version "0.6.0"
  sha256 "c1bca6a7ab53d897493f9d9e378ff0b0ae86d30d11c1bb03f513fdb05c5b1321"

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
  EOS
end
