# Homebrew formula for the CLI. A template: .gitea/scripts/publish-cli.sh fills in
# the @…@ fields for each CLI release and commits the result to the tap on the
# package host. Edit this file, never the tap's copy
class PlatformCli < Formula
  desc "Command-line client for the platform"
  homepage "https://beta.backend.com"
  version "0.595.0"

  on_macos do
    # The bundled Erlang runtime is built for macOS 14 and later
    depends_on macos: :sonoma

    on_arm do
      url "https://packages.backend.com/cli/0.595.0/platform-cli-macos-arm64"
      sha256 "5282508d779dab473e3ba404c7d77c6a50320bfc2bc74a6214a0783fce42892a"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.595.0/platform-cli-macos-amd64"
      sha256 "1f02f5a9466857d7d73fcf4697e834d1aa11e0eb8352acfd282e6afc10ddcf44"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.backend.com/cli/0.595.0/platform-cli-linux-arm64"
      sha256 "93c13c5df5c0cb10a49fa00f20b145745e411b43b4914279616c26758b5e5a25"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.595.0/platform-cli-linux-amd64"
      sha256 "806a3b6d40289408a99c646fc352db2ebfa7877f5e0060ecbbb23df77cb954cb"
    end
  end

  def install
    # The download is the bare binary, named for its platform, and HTTP carries
    # no file mode, so it arrives not executable
    binary = Dir["platform-cli-*"].first
    chmod 0755, binary
    bin.install binary => "platform"
    generate_completions_from_executable(bin/"platform", "completions")
  end

  test do
    assert_equal "platform #{version}", shell_output("#{bin}/platform version").strip
  end
end
