# Homebrew formula for the CLI. A template: .gitea/scripts/publish-cli.sh fills in
# the @…@ fields for each CLI release and commits the result to the tap on the
# package host. Edit this file, never the tap's copy
class PlatformCli < Formula
  desc "Command-line client for the platform"
  homepage "https://beta.backend.com"
  version "0.586.0"

  on_macos do
    # The bundled Erlang runtime is built for macOS 14 and later
    depends_on macos: :sonoma

    on_arm do
      url "https://packages.backend.com/cli/0.586.0/platform-cli-macos-arm64"
      sha256 "9022767400de8b5ea004b38064f4faf3c4a23d7c326a1a27d191eecd33895fb6"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.586.0/platform-cli-macos-amd64"
      sha256 "933daddb8f09a07e47661c222e58b774482d828f75d60ee2cbdaedd266c02573"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.backend.com/cli/0.586.0/platform-cli-linux-arm64"
      sha256 "e0880fcd20adf3bc312aff1e4bd57c2daa898760ea054b0441cb468eaef9d214"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.586.0/platform-cli-linux-amd64"
      sha256 "e94d86afce99fdd8e057db35e203c6c5b0713ce658a1ce76697ab1925d1ae393"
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
