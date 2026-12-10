# Written by scripts/release-orostore.sh into the public oropod/homebrew-tap. Edit the template, not the tap
class Orostore < Formula
  desc "Manage your organisation's Oropod Storage: crew, Seats and managers"
  homepage "https://oropod.com"
  url "https://github.com/oropod/homebrew-tap/releases/download/orostore-v0.10.0/orostore-0.10.0-macos.tar.gz"
  sha256 "1bf45d5a8cca4948458174c7a05dc9927aad7a0e3c8e70ca133220634ddeb0a3"
  version "0.10.0"

  depends_on macos: :sequoia

  def install
    bin.install "orostore"
    doc.install "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/orostore --version").strip
  end
end
