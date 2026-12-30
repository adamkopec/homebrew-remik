class Remik < Formula
  desc "Polish variant of Rummy, played in the terminal"
  homepage "https://github.com/adamkopec/homebrew-remik"
  url "https://github.com/adamkopec/homebrew-remik/releases/download/0.8/remik-0.8.tar.gz"
  sha256 "797606d2de146c84bcf521da183204626f745854a4783b3b13ecba6b36683dde"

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
