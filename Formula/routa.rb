# Written by scripts/update-homebrew-formula.sh in scottzirkel/routa; edits here are
# replaced on the next release.
class Routa < Formula
  desc "Local PHP sites on .test: Caddy, DNS, PHP-FPM and services, no containers"
  homepage "https://github.com/scottzirkel/routa"
  url "https://github.com/scottzirkel/routa/releases/download/v1.19.1/routa_1.19.1_darwin_arm64.tar.gz"
  sha256 "aa37c1d8a0890a32988971e3087713b6a2b3538dc6deb2bdb1ba8cfd1abd68b5"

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
