class Meshfox < Formula
  desc "Markdown canvas with executable code blocks, terminal and web interfaces"
  homepage "https://meshfox.orofarne.net/"
  version "0.44.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.44.0/meshfox-aarch64-apple-darwin.tar.gz"
      sha256 "8862c944ccb4d45104e74641d7707a28ae7f393e1c55e8e593731f1ee6fc44c5"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.44.0/meshfox-x86_64-apple-darwin.tar.gz"
      sha256 "de66b65c572bde81ec4f21a207224a7559351cc10e52819c03d25f596f77db7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.44.0/meshfox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dc592faafceac3a1d577bf8d1f1f5adb930b80e93a6551097697188bbf108e83"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.44.0/meshfox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d4ef73f19c367d5c32fd0031d26082e0be2af74a4c5bc8e727f55a0732897e6d"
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
