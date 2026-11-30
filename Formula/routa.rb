# Written by scripts/update-homebrew-formula.sh in scottzirkel/routa; edits here are
# replaced on the next release.
class Routa < Formula
  desc "Local PHP sites on .test: Caddy, DNS, PHP-FPM and services, no containers"
  homepage "https://github.com/scottzirkel/routa"
  url "https://github.com/scottzirkel/routa/releases/download/v1.17.0/routa_1.17.0_darwin_arm64.tar.gz"
  version "1.17.0"
  sha256 "6bc76d6dd7a448b74eec461196f398cbbaf22f436bf255bf24ad35eafa38fc09"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "caddy"

  def install
    bin.install "routa"
  end

  def caveats
    <<~TEXT
      Set routa up (asks for your password to trust its HTTPS certificate):
        routa install

      Then move it onto ports 80 and 443 and route *.test through it:
        routa cutover

      If Laravel Valet or Herd is running, stop it first.
    TEXT
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/routa version")
  end
end
