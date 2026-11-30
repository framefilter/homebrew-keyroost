# Rendered and pushed to the framefilter/homebrew-keyroost tap automatically
# by .github/workflows/publish.yml. Install with:
#   brew tap framefilter/keyroost && brew install keyroost
class Keyroost < Formula
  desc "Program Token2 Molto2 TOTP tokens and manage FIDO2/OATH/OpenPGP/PIV security keys"
  homepage "https://github.com/framefilter/keyroost"
  version "0.17.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/framefilter/keyroost/releases/download/v0.17.0/keyroost-v0.17.0-macos-universal2.tar.gz"
    sha256 "21ecc04ae81eafa6865498134c0682e9c3b5e36e57f84e0751e165775bbda789"
  end

  on_linux do
    url "https://github.com/framefilter/keyroost/releases/download/v0.17.0/keyroost-v0.17.0-linux-x86_64.tar.gz"
    sha256 "de82f658c90e7d46d5b3fba6855a8699e34b78a3c56a976bb2ca5a8766e6fb35"
    depends_on "pcsc-lite"
  end

  def install
    bin.install "keyroostctl"
    bin.install "keyroost"
    # zsh only works when sourced from ~/.zshrc (see the README), not autoloaded.
    generate_completions_from_executable(bin/"keyroostctl", "completions", shells: [:bash, :fish])
    system bin/"keyroostctl", "manpage", buildpath/"man"
    man1.install Dir[buildpath/"man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyroostctl --version")
    assert_match "keyroostctl", shell_output("#{bin}/keyroostctl completions bash")
  end
end
