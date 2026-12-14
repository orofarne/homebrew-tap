class Meshfox < Formula
  desc "Markdown canvas with executable code blocks, terminal and web interfaces"
  homepage "https://meshfox.orofarne.net/"
  version "0.42.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.42.0/meshfox-aarch64-apple-darwin.tar.gz"
      sha256 "5b568d5743f60f63998dd6e8cf491471c9160068a542cfcd92b31e9442390214"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.42.0/meshfox-x86_64-apple-darwin.tar.gz"
      sha256 "fde689b8441511f6772a0f50bb963b3561f6535e538cd7bb245df860e0c49287"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.42.0/meshfox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f9a1ef9c2a7c6845e0394a0f6f7e3d1be34f94cca3cd6420dda530915c66f4e0"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.42.0/meshfox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d7e1b14c2f07dab41e21a0fa7ff3998bed9fd6b7d6a22381c9577f815f0de59e"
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
