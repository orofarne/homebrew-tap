class Meshfox < Formula
  desc "Markdown canvas with executable code blocks, terminal and web interfaces"
  homepage "https://meshfox.orofarne.net/"
  version "0.40.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.40.0/meshfox-aarch64-apple-darwin.tar.gz"
      sha256 "367e61357d97064d8e2d191c8e81ae3af435c76e2673e48d228fcc6971fa1905"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.40.0/meshfox-x86_64-apple-darwin.tar.gz"
      sha256 "c18a115afb71a86fe0b2fca3116d312e00342d16d938fd6110c87437406a10cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.40.0/meshfox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "39523f0cbad4152e7971f1e8ba36687bfe05a89200c937f380f1886636e1a20d"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.40.0/meshfox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8526278b71560c762d33fda2ec18ec6a35f0cc0dc38ddbb92dc50878cbefabd"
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
