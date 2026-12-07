# Template rendered by .github/workflows/release.yml and pushed to
# pie-ai/homebrew-unpushed. Do not edit the copy in the tap by hand.
class Unpushed < Formula
  desc "Overview of unpushed commits across many git checkouts"
  homepage "https://github.com/pie-ai/unpushed"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/pie-ai/unpushed/releases/download/v#{version}/unpushed-aarch64-apple-darwin.tar.gz"
      sha256 "72b716a62bb313f8f9c4e5e5f23f3791c9f530e05c4a95c6c22139663b3cf885"
    end
    on_intel do
      url "https://github.com/pie-ai/unpushed/releases/download/v#{version}/unpushed-x86_64-apple-darwin.tar.gz"
      sha256 "63e317a17666a4f68df385f70ec2ec401b85a0293d8151f3f6cf98feab099f02"
    end
  end

  # Homebrew on Linux. The same statically linked musl binaries the Debian
  # packages carry, so there is nothing to depend on.
  on_linux do
    on_arm do
      url "https://github.com/pie-ai/unpushed/releases/download/v#{version}/unpushed-aarch64-unknown-linux-musl.tar.gz"
      sha256 "455a33ee56d0dd3350b5699bc0327643c47d05760c58df93b870cd1a1ad77f20"
    end
    on_intel do
      url "https://github.com/pie-ai/unpushed/releases/download/v#{version}/unpushed-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5718f489945a9ddf7310a92bcfbe507887cd3cffe9ca35d8e8420ead853af25c"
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
