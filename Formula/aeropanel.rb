class Aeropanel < Formula
  desc "Slide-in panel for the AeroSpace tiling window manager"
  homepage "https://github.com/slowtroph/aeropanel"
  url "https://github.com/slowtroph/aeropanel/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "3029565f790f454fd04930e7bd1bb18aba921dbff8593f4e4608c6b0213b7c6f"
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

      To add AeroPanel to your Applications folder and start it
      (delete ~/Applications/AeroPanel.app first if it is a copy built from source):
        ln -sfn #{opt_prefix}/AeroPanel.app ~/Applications/AeroPanel.app
        open ~/Applications/AeroPanel.app

      Homebrew refreshes this tap once a day on its own. To get a new release sooner:
        brew update && brew upgrade aeropanel
    EOS
  end

  test do
    contents = prefix/"AeroPanel.app/Contents"
    assert_predicate contents/"MacOS/AeroPanel", :executable?
    plist = shell_output("/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' #{contents}/Info.plist")
    assert_match version.to_s, plist
  end
end
