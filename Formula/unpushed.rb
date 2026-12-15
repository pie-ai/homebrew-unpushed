# Template rendered by .github/workflows/release.yml and pushed to
# pie-ai/homebrew-unpushed. Do not edit the copy in the tap by hand.
class Unpushed < Formula
  desc "Overview of unpushed commits across many git checkouts"
  homepage "https://github.com/pie-ai/unpushed"
  version "0.8.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/pie-ai/unpushed/releases/download/v#{version}/unpushed-aarch64-apple-darwin.tar.gz"
      sha256 "3b41a482f868df6f1bee0b7d1f128f76953bf580557e85830117ec609d8ff37f"
    end
    on_intel do
      url "https://github.com/pie-ai/unpushed/releases/download/v#{version}/unpushed-x86_64-apple-darwin.tar.gz"
      sha256 "64d83500b14f81002784083f402808fcbcd2b875d09df3a26429a49b093ade34"
    end
  end

  # Homebrew on Linux. The same statically linked musl binaries the Debian
  # packages carry, so there is nothing to depend on.
  on_linux do
    on_arm do
      url "https://github.com/pie-ai/unpushed/releases/download/v#{version}/unpushed-aarch64-unknown-linux-musl.tar.gz"
      sha256 "af4d7a82e4e64bb351ab18dd47c1894f2b4e1aeec0d8180701f48f4d8b7589fd"
    end
    on_intel do
      url "https://github.com/pie-ai/unpushed/releases/download/v#{version}/unpushed-x86_64-unknown-linux-musl.tar.gz"
      sha256 "def2c5241ff5dc81a6b39257d1b08c06bef5634605c6407fc44879f82a2ad099"
    end
  end

  def install
    # libgit2 is compiled into the binary, so there is no depends_on for it.
    bin.install "unpushed"
    man1.install "unpushed.1"
    bash_completion.install "unpushed.bash" => "unpushed"
    zsh_completion.install "_unpushed"
    fish_completion.install "unpushed.fish"
    doc.install "README.md", "CHANGELOG.md", "THIRD-PARTY-LICENSES.md"
  end

  def caveats
    <<~EOS
      The 'g' key opens gitui in the selected repository. It is optional:
        brew install gitui
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unpushed --version")
    # An empty directory holds no checkouts, which is an error by design.
    assert_match "no git checkouts", shell_output("#{bin}/unpushed #{testpath} 2>&1", 1)
  end
end
