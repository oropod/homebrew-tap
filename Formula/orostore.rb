# Written by scripts/release-orostore.sh into the public oropod/homebrew-tap. Edit the template, not the tap
class Orostore < Formula
  desc "Manage your organisation's Oropod Storage, and mirror folders to it"
  homepage "https://oropod.com"
  url "https://github.com/oropod/homebrew-tap/releases/download/orostore-v0.10.1/orostore-0.10.1-macos.tar.gz"
  sha256 "632ffc6b7d87908e8c348c97c9810b4b96f0ba6506195a2468bd238cc5839fd6"
  version "0.10.1"

  depends_on macos: :sequoia

  def install
    bin.install "orostore"
    doc.install "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/orostore --version").strip
  end
end
