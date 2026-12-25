class Aeropanel < Formula
  desc "Slide-in panel for the AeroSpace tiling window manager"
  homepage "https://github.com/slowtroph/aeropanel"
  url "https://github.com/slowtroph/aeropanel/archive/refs/tags/v0.2.3.tar.gz"
  sha256 "68f86a33d48dc13c73fc4354305865bfa2ff9f11861bf0e942c25e100f79184f"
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
