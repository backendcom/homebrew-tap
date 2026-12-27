# Homebrew formula for the CLI. A template: .gitea/scripts/publish-cli.sh fills in
# the @…@ fields for each CLI release and commits the result to the tap on the
# package host. Edit this file, never the tap's copy
class PlatformCli < Formula
  desc "Command-line client for the platform"
  homepage "https://beta.backend.com"
  version "0.583.0"

  on_macos do
    # The bundled Erlang runtime is built for macOS 14 and later
    depends_on macos: :sonoma

    on_arm do
      url "https://packages.backend.com/cli/0.583.0/platform-cli-macos-arm64"
      sha256 "1b8662ef17ef2c34cb03aeb7296806d6e0791c139386551e75cf83636f179663"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.583.0/platform-cli-macos-amd64"
      sha256 "6604a6b5dcd184851462ece5b728c72a705a831a9ac04b88ae5a0dbf6a2d7128"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.backend.com/cli/0.583.0/platform-cli-linux-arm64"
      sha256 "e576d00998470b3fec9bb672062dcd4d919c2a69667a017f31897e365f9e6645"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.583.0/platform-cli-linux-amd64"
      sha256 "ed27e6134d8a1b90a5a3ead157e846bd751a6874e24594f1f5e49c1608403d76"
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
