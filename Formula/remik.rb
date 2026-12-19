class Remik < Formula
  desc "Polish variant of Rummy, played in the terminal"
  homepage "https://github.com/adamkopec/homebrew-remik"
  url "https://github.com/adamkopec/homebrew-remik/releases/download/0.5/remik-0.5.tar.gz"
  sha256 "c7748f177063dd8a5003b3fdaef0142249b6ca8358558317c2cd824dc4bf5195"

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
