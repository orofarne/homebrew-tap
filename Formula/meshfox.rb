class Meshfox < Formula
  desc "Markdown canvas with executable code blocks, terminal and web interfaces"
  homepage "https://meshfox.orofarne.net/"
  version "0.41.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.41.1/meshfox-aarch64-apple-darwin.tar.gz"
      sha256 "31aa8a0fb1d495e92e3438ddbd11f3a3ef08340f9255df88fe4d6611d43c9e71"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.41.1/meshfox-x86_64-apple-darwin.tar.gz"
      sha256 "1f41b2e7a9548ea69e4f667fe05c268a116e7b563215ed2341af731ffd562b5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.41.1/meshfox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a52a92f0e2fa2d6784f2ff395eb6a3f832ac4290a560f8a6140328eb4eaf8645"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.41.1/meshfox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7bb4087c54f63c070c7d91e322e3cf84ea6c959a693e96034fb800ca28959537"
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
