class Zmanager < Formula
  desc "Universal file archiver for fast compression and safe extraction (offline signer)"
  homepage "https://github.com/tzap-org/zmanager"
  version "2.4.0"
  license all_of: ["Apache-2.0", :cannot_represent]


  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tzap-org/zmanager/releases/download/v2.4.0/zm-aarch64-apple-darwin.tar.gz"
      sha256 "76c2fb34014684d0f53b0a73dfd944ebeb5c3984fd80b3b54b44ab963d49e5ad"
    else
      url "https://github.com/tzap-org/zmanager/releases/download/v2.4.0/zm-x86_64-apple-darwin.tar.gz"
      sha256 "6abae8d773bf2138d0848cb84eb00f39f273bc7c2ed2428b0a7687d5c308a4a2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tzap-org/zmanager/releases/download/v2.4.0/zm-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fcd7627341bf0775a94d7a010799c200d1996265455e00fbf473c2242cdb6a2b"
    else
      url "https://github.com/tzap-org/zmanager/releases/download/v2.4.0/zm-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9a52bdcd7bd581b0509461b7a1d5bfa525b9d44a4f721186b27221369be374c5"
    end
  end

  def install
    bin.install "zm"
    man1.install "man/man1/zm.1"
    bash_completion.install "completions/zm.bash" => "zm"
    zsh_completion.install "completions/_zm" => "_zm"
    fish_completion.install "completions/zm.fish"
    doc.install "README.md", "LICENSE", "NOTICE", "THIRD_PARTY_NOTICES.md"
  end

  def caveats
    <<~EOS
      Shell completions are installed for bash, zsh, and fish.
      Bash users can enable completion without extra packages by adding:
        source #{HOMEBREW_PREFIX}/etc/bash_completion.d/zm

      Or generate completions manually:
        source <(zm completions bash)

      PowerShell users can generate a completer manually:
        zm completions powershell > zm.ps1
    EOS
  end

  test do
    assert_match "zm #{version}", shell_output("#{bin}/zm --version")

    (testpath/"payload.txt").write("hello from Homebrew\n")
    system bin/"zm", "create", "payload.zip", "payload.txt"
    system bin/"zm", "test", "payload.zip"
  end
end
