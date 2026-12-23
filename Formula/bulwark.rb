# typed: false
# frozen_string_literal: true

# Homebrew formula for bulwark. On macOS the tarball is self-contained: the CLI plus
# the signed + notarized Endpoint Security gate bundle, and the CLI finds the gate
# automatically. On Linux the gate is fanotify (kernel built-in), so only the CLI ships.
class Bulwark < Formula
  desc "Kernel-boundary file-read gate for AI agent process trees"
  homepage "https://obstalabs.dev/bulwark"
  version "0.13.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/obstalabs/bulwark/releases/download/v0.13.0/bulwark-0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "b2666b6376c1b2c5a53b8733ba9d576197ac26ad48a16c3c3f39ee1727c6b468"

      define_method(:install) do
        bin.install "bulwark"
        libexec.install "bulwark_es_gate.app"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/obstalabs/bulwark/releases/download/v0.13.0/bulwark-0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "55f2b8d917f5de8a256f33767c1f52a05606182823b411fa61a042f9224427f2"

      define_method(:install) do
        bin.install "bulwark"
        libexec.install "bulwark_es_gate.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/obstalabs/bulwark/releases/download/v0.13.0/bulwark-0.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ddfb42a3833bc8ed1913df166bfa6f4267d13a440f9170987e2baf24a66a8d87"

      define_method(:install) do
        bin.install "bulwark"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/obstalabs/bulwark/releases/download/v0.13.0/bulwark-0.13.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "63af8fe1490b10602d1f7d3069a90ade05b76571d6c2ddd34bc2e7a52eb65917"

      define_method(:install) do
        bin.install "bulwark"
      end
    end
  end

  def caveats
    <<~EOS
      Since 0.11.0 bulwark refuses to run as root from a path a non-root user can
      modify, which includes the Homebrew prefix. Install a root-owned engine once
      and use the path it prints for privileged runs:
        sudo "$(brew --prefix)/bin/bulwark" install-root

      Linux: the gate is fully functional (fanotify). Run as root for protected reads:
        sudo <installed> run --protect ~/.ssh -- <agent>

      macOS: kernel enforcement uses a signed Endpoint Security gate, installed with
      this formula (the CLI finds it automatically — no setup needed).

      REQUIRED on macOS: grant Full Disk Access to your terminal app, or the gate
      cannot start (you'll see "es_new_client failed: 4"). System Settings ->
      Privacy & Security -> Full Disk Access -> add your terminal -> then fully quit
      and reopen it.

      Then (run as root, with the path install-root printed):
        sudo "$(brew --prefix)/bin/bulwark" doctor
        sudo <installed> run --protect ~/.ssh -- <agent>

      If sudo reports "bulwark: command not found", sudo's secure_path excludes
      Homebrew's bin. Run it by full path:
        sudo "$(brew --prefix)/bin/bulwark" doctor

      Advanced: override the gate location with BULWARK_MACOS_ES_GATE if needed.
    EOS
  end

  test do
    assert_match "bulwark", shell_output("#{bin}/bulwark --version")
  end
end
