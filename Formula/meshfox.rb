class Meshfox < Formula
  desc "Markdown canvas with executable code blocks, terminal and web interfaces"
  homepage "https://meshfox.orofarne.net/"
  version "0.39.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.39.0/meshfox-aarch64-apple-darwin.tar.gz"
      sha256 "9df485e9d42fe3f0e8a9df40d0f7c820f62be9a1789fef2a9958f7cd3933ec81"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.39.0/meshfox-x86_64-apple-darwin.tar.gz"
      sha256 "2d0f2e5802784774d800fc3aec6f7659bd8ff5ea0ae667fb3b335625f96380c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.39.0/meshfox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f4939441bea6ce8794280c0687cea76e73bdc4b5a9daefc18481b3cb619f4273"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.39.0/meshfox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6182495adf224ce478c29c843a332d2b1a4e2009a55d904b4e71baf2553ded0a"
    end
  end

  def install
    bin.install "meshfox"
    (share/"meshfox").mkpath
    (share/"meshfox/install-method").write "homebrew\n"
  end

  def caveats
    <<~EOS
      Update this installation with Homebrew:
        brew upgrade orofarne/tap/meshfox
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/meshfox --version")
    update_message = shell_output("#{bin}/meshfox check-updates --yes")
    assert_match "managed by a package manager", update_message
    assert_match "brew upgrade orofarne/tap/meshfox", update_message
    (testpath/"smoke.canvas.md").write <<~EOS
      <!-- meshfox:canvas -->
      # Homebrew test
      <!-- meshfox:node id="root" -->
      A canvas installed and validated through Homebrew.
    EOS
    system bin/"meshfox", "validate", testpath/"smoke.canvas.md"
  end
end
