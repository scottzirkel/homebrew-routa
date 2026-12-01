# Written by scripts/update-homebrew-formula.sh in scottzirkel/routa; edits here are
# replaced on the next release.
class Routa < Formula
  desc "Local PHP sites on .test: Caddy, DNS, PHP-FPM and services, no containers"
  homepage "https://github.com/scottzirkel/routa"
  url "https://github.com/scottzirkel/routa/releases/download/v1.19.0/routa_1.19.0_darwin_arm64.tar.gz"
  sha256 "c8cf2caf443ac4cc3f1a8de19be68435381dc29cbfe7b3463c9fe2f76b1f8378"

  depends_on arch: :arm64
  depends_on "caddy"
  depends_on :macos

  def install
    bin.install "routa"
  end

  def caveats
    <<~TEXT
      Set routa up (asks for your password once):
        routa install

      Then, in a project folder:
        routa link
      and open https://<folder>.test.

      Coming from Laravel Sail? Run "sail down" first: Sail's Docker holds
      port 80. Quit Herd or Valet the same way.
    TEXT
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/routa version")
  end
end
