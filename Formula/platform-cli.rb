# Homebrew formula for the CLI. A template: .gitea/scripts/publish-cli.sh fills in
# the @…@ fields for each CLI release and commits the result to the tap on the
# package host. Edit this file, never the tap's copy
class PlatformCli < Formula
  desc "Command-line client for the platform"
  homepage "https://beta.backend.com"
  version "0.589.0"

  on_macos do
    # The bundled Erlang runtime is built for macOS 14 and later
    depends_on macos: :sonoma

    on_arm do
      url "https://packages.backend.com/cli/0.589.0/platform-cli-macos-arm64"
      sha256 "9931b8cefd1041a3c05898fd2a2b14c352dc60531281adaec915c1e29a7aa321"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.589.0/platform-cli-macos-amd64"
      sha256 "78ed944451094425a8dff445a7071bbc8168f1a9ad1727383b0887a775a7cfe8"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.backend.com/cli/0.589.0/platform-cli-linux-arm64"
      sha256 "4749fc332f4ea8be17b52db87b1f403f1a84927533108bd58689fad704f5ab48"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.589.0/platform-cli-linux-amd64"
      sha256 "b77c3cc50c691b17069b20c64997cd76b44988f3e68a06f28612f0b10ac4587a"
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
