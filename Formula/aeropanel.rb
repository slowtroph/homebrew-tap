class Aeropanel < Formula
  desc "Slide-in panel for the AeroSpace tiling window manager"
  homepage "https://github.com/slowtroph/aeropanel"
  url "https://github.com/slowtroph/aeropanel/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ee01d9e621a281a3d67ed919a193fe4de219a8e5537a014cd7f4e4829c45168b"
  license "MIT"
  head "https://github.com/slowtroph/aeropanel.git", branch: "main"

  depends_on macos: :sonoma

  def install
    system "./build.sh", "--output", buildpath/"out"
    prefix.install "out/AeroPanel.app"
  end

  def caveats
    <<~EOS
      AeroPanel needs AeroSpace 0.21.0 or newer:
        brew install --cask nikitabobko/tap/aerospace

      To add AeroPanel to your Applications folder and start it:
        ln -sfn #{opt_prefix}/AeroPanel.app ~/Applications/AeroPanel.app
        open ~/Applications/AeroPanel.app
    EOS
  end

  test do
    contents = prefix/"AeroPanel.app/Contents"
    assert_predicate contents/"MacOS/AeroPanel", :executable?
    plist = shell_output("/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' #{contents}/Info.plist")
    assert_match version.to_s, plist
  end
end
