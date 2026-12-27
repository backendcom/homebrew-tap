# Homebrew formula for the CLI. A template: .gitea/scripts/publish-cli.sh fills in
# the @…@ fields for each CLI release and commits the result to the tap on the
# package host. Edit this file, never the tap's copy
class PlatformCli < Formula
  desc "Command-line client for the platform"
  homepage "https://beta.backend.com"
  version "0.582.0"

  on_macos do
    # The bundled Erlang runtime is built for macOS 14 and later
    depends_on macos: :sonoma

    on_arm do
      url "https://packages.backend.com/cli/0.582.0/platform-cli-macos-arm64"
      sha256 "473b1c624c9ef9c9cb96342c5ec5e64b969ff3e177411a3372de951ce875f2a5"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.582.0/platform-cli-macos-amd64"
      sha256 "ecccad6b0b6c1dfba2543a52fecaea51f8db83e2f72f4634dc3cc517215246ee"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.backend.com/cli/0.582.0/platform-cli-linux-arm64"
      sha256 "13bbd634542138c5d23d1979f97e12012c5fa84ac89a08ae2c4b41481d3a95ab"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.582.0/platform-cli-linux-amd64"
      sha256 "7eb35f29b2a2c7284d5061077cc5c9a48f3c39e4eb4cece5786c4c1babe1fb1d"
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
