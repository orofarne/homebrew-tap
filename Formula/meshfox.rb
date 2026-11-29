class Meshfox < Formula
  desc "Markdown canvas with executable code blocks, terminal and web interfaces"
  homepage "https://meshfox.orofarne.net/"
  version "0.41.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.41.0/meshfox-aarch64-apple-darwin.tar.gz"
      sha256 "0cd91517fd2dbd55618e4d3df3c63acce7caf49e7d8d6e5df6aca90afdd717d7"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.41.0/meshfox-x86_64-apple-darwin.tar.gz"
      sha256 "541ae88cdbc7da13dbc9790016ac336bb76281106c05d8939122e2f418db5167"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.41.0/meshfox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d6bd1f1543377599846716ff39ed51bb807505fea2733e6a6416414cd5a32166"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.41.0/meshfox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "900287f2ab5829bb53e9f3ce0f7eb2ba9ef8c2209b7043ceab78d8a6e5562770"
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
