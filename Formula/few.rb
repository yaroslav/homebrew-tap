# Written for each release of few by scripts/homebrew-formula.sh from
# packaging/homebrew/few.rb in few's repository: a change belongs there,
# not here.
class Few < Formula
  desc "Omnivorous terminal reader and pager"
  homepage "https://github.com/yaroslav/few"
  version "0.1.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/yaroslav/few/releases/download/v0.1.1/" \
          "few-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "8120c1892d6358bf573872d618b06ee6c227a6e925bd8101ab05df935c102345"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yaroslav/few/releases/download/v0.1.1/" \
          "few-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c633cc73382aa3ea7248de93ffd3a31db2c43c7c90a52c9e931b56bcddb81b3e"
    end
    on_arm do
      url "https://github.com/yaroslav/few/releases/download/v0.1.1/" \
          "few-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "51be99e039995b1a27955bd765bac49726239657326f4df2b9be5f9612d6b072"
    end
  end

  def install
    bin.install "few"
    man1.install "few.1"
  end

  def caveats
    <<~EOS
      To make few the pager of git, man, psql, journalctl and other
      programs, set PAGER in your shell's startup file:

        bash, ~/.bashrc (on macOS also ~/.bash_profile):
          export PAGER=few
        zsh, ~/.zshrc:
          export PAGER=few
        sh, ksh, dash, ~/.profile:
          export PAGER=few
        fish, run once (it is remembered):
          set -Ux PAGER few
        nushell, env.nu ($nu.env-path):
          $env.PAGER = "few"
        PowerShell, $PROFILE:
          $env:PAGER = "few"

      Open a new terminal for it to take effect. man reads $PAGER too
      unless MANPAGER is set. Some programs have a setting of their own:

        git config --global core.pager few   # git (or set GIT_PAGER)
        export PSQL_PAGER=few                # psql
        export SYSTEMD_PAGER=few             # systemctl, journalctl
        export MANPAGER=few                  # man alone
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/few --version")
    assert_equal "plain text\n", pipe_output(bin/"few", "plain text\n")
  end
end
