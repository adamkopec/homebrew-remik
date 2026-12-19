class Remik < Formula
  desc "Polish variant of Rummy, played in the terminal"
  homepage "https://github.com/adamkopec/homebrew-remik"
  url "https://github.com/adamkopec/homebrew-remik/releases/download/0.6/remik-0.6.tar.gz"
  sha256 "1ada1abb7d5b8a33379e0893493a3647e968513b686b8bef95f7afea1de42949"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    libexec.install "remik", "RemikTerminal_RemikTerminal.bundle"
    bin.write_exec_script libexec/"remik"
  end

  test do
    assert_match "Użycie: remik", shell_output("#{bin}/remik --help 2>&1", 1)
  end
end
