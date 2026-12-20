class AgentDo < Formula
  desc "Execution, coordination, and quality runtime for AI coding fleets"
  homepage "https://github.com/ovachiever/agent-do"
  version "2.1.0"
  license "MIT"

  depends_on "bash"
  depends_on "python@3.12"
  depends_on "tmux"

  on_macos do
    url "https://github.com/ovachiever/agent-do/releases/download/v2.1.0/agent-do-v2.1.0-macos-universal.tar.gz"
    sha256 "aa3ea26ac0f1e7b68f989558641bd48d5662816df745cd369700170a50ec4451"
  end

  on_linux do
    on_arm do
      url "https://github.com/ovachiever/agent-do/releases/download/v2.1.0/agent-do-v2.1.0-linux-arm64.tar.gz"
      sha256 "c1b9c8952183a3d6bd17477b8063d5360ce36aad5bedb16a597ff9ee9781166b"
    end
    on_intel do
      url "https://github.com/ovachiever/agent-do/releases/download/v2.1.0/agent-do-v2.1.0-linux-x86_64.tar.gz"
      sha256 "c305ea9aead779fe91e81edb65b02d1775d2f652fed892ce999f669bc741f900"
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
