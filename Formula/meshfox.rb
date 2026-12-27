class Meshfox < Formula
  desc "Markdown canvas with executable code blocks, terminal and web interfaces"
  homepage "https://meshfox.orofarne.net/"
  version "0.45.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.45.0/meshfox-aarch64-apple-darwin.tar.gz"
      sha256 "40c1dd392855525e1becd93f23b4950049679f2654585f51e9ed893e4da96870"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.45.0/meshfox-x86_64-apple-darwin.tar.gz"
      sha256 "e7ad3095be749bbe007d167ae189cd2afe7f35aee6850b9f39b66156cdef901c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.45.0/meshfox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dd47c1526ca7f0167b810e011fecff6012a3ea31533630eed1795aebf847678b"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.45.0/meshfox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e38e74992770d7e892857322b8bee5c7eb94a8109365507f4f111488b88a8860"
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
