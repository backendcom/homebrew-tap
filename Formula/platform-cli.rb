# Homebrew formula for the CLI. A template: .gitea/scripts/publish-cli.sh fills in
# the @…@ fields for each CLI release and commits the result to the tap on the
# package host. Edit this file, never the tap's copy
class PlatformCli < Formula
  desc "Command-line client for the platform"
  homepage "https://beta.backend.com"
  version "0.593.0"

  on_macos do
    # The bundled Erlang runtime is built for macOS 14 and later
    depends_on macos: :sonoma

    on_arm do
      url "https://packages.backend.com/cli/0.593.0/platform-cli-macos-arm64"
      sha256 "4c019f91176d63485c6b68aab5d809d9087b40a155b97d7593e18978f98ffba7"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.593.0/platform-cli-macos-amd64"
      sha256 "8d49e46d3602580f67bca9f8a3cce41e20f9ae93884e3473f5e380417d3c6603"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.backend.com/cli/0.593.0/platform-cli-linux-arm64"
      sha256 "b69d8a601c6a30f117adfca4ec8f1a20b2312d4b1d6988f506d37e03294b5ce9"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.593.0/platform-cli-linux-amd64"
      sha256 "39c687f313dec10320664b993b1088642a753efd1766449f0ff91ddf3e5c8d1c"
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
