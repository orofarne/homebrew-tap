class Meshfox < Formula
  desc "Markdown canvas with executable code blocks, terminal and web interfaces"
  homepage "https://meshfox.orofarne.net/"
  version "0.46.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.46.1/meshfox-aarch64-apple-darwin.tar.gz"
      sha256 "877269d1a908a6f6b29c899088a99585da480b2c8f70d11a724a0102e06c9014"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.46.1/meshfox-x86_64-apple-darwin.tar.gz"
      sha256 "651a6fea7b4bf4ceed0726ee605288b4a3dc0d740ca2d690f18a66dda73a42fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.46.1/meshfox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0def934d80fbe29e0cd7d3f449df20bf4a9b6a58c0f03d50f346128ee96d5ba4"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.46.1/meshfox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e5c2bc83f4ef22b4c39528f42dcc7af02f97015ec16597dfad82565a95c937b7"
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
