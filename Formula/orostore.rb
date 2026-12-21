# Written by scripts/release-orostore.sh into the public oropod/homebrew-tap. Edit the template, not the tap
class Orostore < Formula
  desc "Manage your organisation's Oropod Storage, and mirror folders to it"
  homepage "https://oropod.com"
  url "https://github.com/oropod/homebrew-tap/releases/download/orostore-v0.11.0/orostore-0.11.0-macos.tar.gz"
  sha256 "eead0ac122a95a79f6b9c94f9e1675f09bb54f095a41ee0772321048f54ef919"
  version "0.11.0"

  depends_on macos: :sequoia

  def install
    bin.install "orostore"
    doc.install "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/orostore --version").strip
  end
end
