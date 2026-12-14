class Meshfox < Formula
  desc "Markdown canvas with executable code blocks, terminal and web interfaces"
  homepage "https://meshfox.orofarne.net/"
  version "0.42.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.42.1/meshfox-aarch64-apple-darwin.tar.gz"
      sha256 "9b9b73424154977b14c83f6970570ca774e45b60b0f4c4878fab726cb2986bbd"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.42.1/meshfox-x86_64-apple-darwin.tar.gz"
      sha256 "99a06eb6ea7a9ba8e791feab6534e53616cb035fefc14f0b080d88d065964b3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orofarne/meshfox/releases/download/v0.42.1/meshfox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dd54b8bac6906ba02b292fc842656a2bdbb2f022cf677e820fe4a9793fc43259"
    end

    on_intel do
      url "https://github.com/orofarne/meshfox/releases/download/v0.42.1/meshfox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "760a1d2476453693658531b3639384b8dc54e185767eac4a14652d823b7afb31"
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
