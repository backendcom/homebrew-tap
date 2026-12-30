# Homebrew formula for the CLI. A template: .gitea/scripts/publish-cli.sh fills in
# the @…@ fields for each CLI release and commits the result to the tap on the
# package host. Edit this file, never the tap's copy
class PlatformCli < Formula
  desc "Command-line client for the platform"
  homepage "https://beta.backend.com"
  version "0.592.0"

  on_macos do
    # The bundled Erlang runtime is built for macOS 14 and later
    depends_on macos: :sonoma

    on_arm do
      url "https://packages.backend.com/cli/0.592.0/platform-cli-macos-arm64"
      sha256 "7a7f4fca47940248082acefdbe71ddd235f9fc48cd838b0ecb5c3540cdc55d74"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.592.0/platform-cli-macos-amd64"
      sha256 "8615ffaa8c89ad90c3b0d15cdc2c5895619d8b1927e0f1444e5e9edc781f9929"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.backend.com/cli/0.592.0/platform-cli-linux-arm64"
      sha256 "e9f5caf3c4ac21948f45bb82ae60a96682915ec872d54c12efa5188f68613a76"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.592.0/platform-cli-linux-amd64"
      sha256 "04057572e3dcbef6c9ef12a562baf592afc3a7833ea930eff7db8a02f272756f"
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
