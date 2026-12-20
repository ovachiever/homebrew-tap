class AgentDo < Formula
  desc "Execution, coordination, and quality runtime for AI coding fleets"
  homepage "https://github.com/ovachiever/agent-do"
  version "2.1.1"
  license "MIT"

  depends_on "bash"
  depends_on "python@3.12"
  depends_on "tmux"

  on_macos do
    url "https://github.com/ovachiever/agent-do/releases/download/v2.1.1/agent-do-v2.1.1-macos-universal.tar.gz"
    sha256 "cdf4e0a18ed035ee6a614ae38cb3e0cb8b443a4acb4cf5221854aab16733db65"
  end

  on_linux do
    on_arm do
      url "https://github.com/ovachiever/agent-do/releases/download/v2.1.1/agent-do-v2.1.1-linux-arm64.tar.gz"
      sha256 "55cdd16f5d9d1a82484b6a7415bbc665b9bceca1c1816c442bda9a7273db9111"
    end
    on_intel do
      url "https://github.com/ovachiever/agent-do/releases/download/v2.1.1/agent-do-v2.1.1-linux-x86_64.tar.gz"
      sha256 "fca0220218e196ee311be25f610cbde0913ba0515f5870b87aad0b76054ea4aa"
    end
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/54/ed/79a089b6be93607fa5cdaedf301d7dfb23af5f25c398d5ead2525b063e17/pyyaml-6.0.2.tar.gz"
    sha256 "d584d9ec91ad65861cc08d42e834324ef890a082e591037abe114850ff7bbc3e"
  end

  def install
    libexec.install Dir["*"]
    libexec.install ".release-manifest.json" if File.exist?(".release-manifest.json")

    python3 = Formula["python@3.12"].opt_bin/"python3.12"
    venv_dir = libexec/".venv"
    system python3, "-m", "venv", venv_dir
    resource("pyyaml").stage do
      system venv_dir/"bin/pip", "install", "--no-deps", "--no-build-isolation", "."
    end

    bin.install_symlink libexec/"agent-do"
  end

  def caveats
    <<~EOS
      To register lifecycle hooks for your installed coding agents (Claude Code,
      Codex, Antigravity CLI, Cursor CLI, Factory Droid, Sourcegraph Amp, OpenCode):
        "#{opt_libexec}/install.sh" --lazy-browsers --register-hooks
    EOS
  end

  test do
    assert_match "agent-do", shell_output("#{bin}/agent-do --help")
    assert_match "state", shell_output("#{bin}/agent-do manna state --help")
  end
end
