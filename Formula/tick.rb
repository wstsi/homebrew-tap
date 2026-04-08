class Tick < Formula
  desc "Modern cron alternative with human-readable schedules, retries, and execution history"
  homepage "https://github.com/wstsi/verbose-octo-potato"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wstsi/verbose-octo-potato/releases/download/v#{version}/tick-aarch64-apple-darwin.tar.gz"
      sha256 "5579f29ab926571247226aae6a7f3168e2aef6cac7770fb755f9680e4459ecb7"
    end

    on_intel do
      url "https://github.com/wstsi/verbose-octo-potato/releases/download/v#{version}/tick-x86_64-apple-darwin.tar.gz"
      sha256 "3c66f40f6e0b9849dd9c5b8ac9b53707b91a937c39445353818a046e7dc7d309"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wstsi/verbose-octo-potato/releases/download/v#{version}/tick-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f9c38b4d54b4fdb91409e0ec2fdbff2690f96846315ff8ece0690330cfbc0db"
    end

    on_intel do
      url "https://github.com/wstsi/verbose-octo-potato/releases/download/v#{version}/tick-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f6a3c0a5a8e0274e6603603ab67c451d4918cb914fdcc1cbbc1202b5dba6aeb"
    end
  end

  def install
    bin.install "tick"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tick --version")
  end
end
