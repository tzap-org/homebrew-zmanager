class ZmanagerFull < Formula
  desc "Universal file archiver with hosted identity and enrollment support"
  homepage "https://github.com/tzap-org/zmanager"
  version "2.4.0"
  license all_of: ["Apache-2.0", :cannot_represent]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tzap-org/zmanager/releases/download/v2.4.0/zm-full-aarch64-apple-darwin.tar.gz"
      sha256 "2dd7a6bdd5aae946a8c3a822b99f340d9456e775392f70bad8d67d12d06e0148"
    else
      url "https://github.com/tzap-org/zmanager/releases/download/v2.4.0/zm-full-x86_64-apple-darwin.tar.gz"
      sha256 "cc865309cf112f3fd49def36f48992ed2770fc7fa2791cf7166429c6a6973960"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tzap-org/zmanager/releases/download/v2.4.0/zm-full-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4895f5f1b0951b1d47f3fd903192e5b9f3820db4c15ba180b78ae6b108a0e4f4"
    else
      url "https://github.com/tzap-org/zmanager/releases/download/v2.4.0/zm-full-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7f93d192627a679573e0bd1ebd5caa07290f9a4de0fc109958f623e9589c7f65"
    end
  end

  def install
    bin.install "zm-full" => "zm"
    man1.install "man/man1/zm.1"
    bash_completion.install "completions/zm.bash" => "zm"
    zsh_completion.install "completions/_zm" => "_zm"
    fish_completion.install "completions/zm.fish"
    doc.install "README.md", "LICENSE", "NOTICE", "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match "zm #{version}", shell_output("#{bin}/zm --version")
    (testpath/"payload.txt").write("hello from Homebrew\n")
    system bin/"zm", "create", "payload.zip", "payload.txt"
    system bin/"zm", "test", "payload.zip"
  end
end
