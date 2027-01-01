class Remik < Formula
  desc "Polish variant of Rummy, played in the terminal"
  homepage "https://github.com/adamkopec/homebrew-remik"
  url "https://github.com/adamkopec/homebrew-remik/releases/download/0.9/remik-0.9.tar.gz"
  sha256 "d0e9576e9f2568fd0c4eb8169970bb14d3ea7ec1e8da3bfdb7165fcb715103e8"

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
