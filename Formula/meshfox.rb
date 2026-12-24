class Meshfox < Formula
  desc "Markdown canvas with executable code blocks, terminal and web interfaces"
  homepage "https://meshfox.orofarne.net/"
  version "0.43.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.43.1/meshfox-aarch64-apple-darwin.tar.gz"
      sha256 "1edbc6b48707f6ada647e4c8b1ce53dfdf61a0d002a307062c748f6dd45a3b31"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.43.1/meshfox-x86_64-apple-darwin.tar.gz"
      sha256 "4f4f4aa95d33c3c8498aee7c1adac527a9d0a3da8fc499514566d88cd3ba1580"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.43.1/meshfox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a140c0b11dce2fc526bc9fc498c8fbb4ad2a1aeb9dceaae953484cb3cdc22648"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.43.1/meshfox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd4aa5b14f1955114079c61c7119445a090ed602b76ab6a91cbe08177a25e7da"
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
