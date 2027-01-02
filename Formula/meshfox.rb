class Meshfox < Formula
  desc "Markdown canvas with executable code blocks, terminal and web interfaces"
  homepage "https://meshfox.orofarne.net/"
  version "0.47.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.47.0/meshfox-aarch64-apple-darwin.tar.gz"
      sha256 "f53361d5bc7dd3eaafe406a7b8a802669c556537a05ff75422f82b40c7c47cf1"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.47.0/meshfox-x86_64-apple-darwin.tar.gz"
      sha256 "b66be9cda778567b509eacd136aabf7fdf2cbc2d5db4a9bd732e784de4e34033"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.47.0/meshfox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4878ecbbb476140b5b6e39d3b7843731226da6f6ab4a24250cbe90eb362d0a95"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.47.0/meshfox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "87237c6b80a2f4033819adccde62d83236af580763bd31c6837514ecaf63f515"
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
