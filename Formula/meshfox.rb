class Meshfox < Formula
  desc "Markdown canvas with executable code blocks, terminal and web interfaces"
  homepage "https://meshfox.orofarne.net/"
  version "0.46.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.46.0/meshfox-aarch64-apple-darwin.tar.gz"
      sha256 "6504ffc273e0440da7908d83fcf733ad13c4be6d8193fd5eeaa2690db2a3beda"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.46.0/meshfox-x86_64-apple-darwin.tar.gz"
      sha256 "8050c0e0fe224f8507d0c460934f00de8951766f0d56d7e2a4c0336bc748d265"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.46.0/meshfox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "826006becb20117ad58eb618bb5d4a67049581d0e1e69f6eef8a91a04df96262"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.46.0/meshfox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff6d18442555a57b0b9730c81c14fbb2a03571e698742f26c41ab52e00f6ea01"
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
