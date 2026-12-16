# Homebrew formula for c4mp (tap tgsoon2002/homebrew-c4mp, file Formula/c4mp.rb). Formerly c4pm (formula_renames.json).
# Installs the prebuilt single-file executables from github.com/tgsoon2002/c4mp-releases (no linux-arm64 build).
class C4mp < Formula
  desc "Zoomable C4 architecture map you and your AI agents share: plan, code and board"
  homepage "https://github.com/tgsoon2002/c4mp"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tgsoon2002/c4mp-releases/releases/download/v#{version}/c4mp-#{version}-darwin-arm64"
      sha256 "8019698a77cadefecdb923f167543110f625e72566c7f9369b18628c1d2fb786"
    end
    on_intel do
      url "https://github.com/tgsoon2002/c4mp-releases/releases/download/v#{version}/c4mp-#{version}-darwin-x64"
      sha256 "b628d0efa8d844ac407af1cb8ecb484472d8f6531136e37a268291bef4bf7e6d"
    end
  end

  on_linux do
    depends_on arch: :x86_64 # no linux-arm64 build yet

    on_intel do
      url "https://github.com/tgsoon2002/c4mp-releases/releases/download/v#{version}/c4mp-#{version}-linux-x64"
      sha256 "79f886533e82fa873923005f2e0df36cf89a5e6d1d58c94e5977df8c92d812ad"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "x64"
    # The download is the bare executable; bin.install renames it and sets it executable.
    bin.install "c4mp-#{version}-#{os}-#{arch}" => "c4mp"
    # The old command name keeps working for two versions (it prints a one-line note).
    bin.install_symlink "c4mp" => "c4pm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/c4mp --version").strip
  end
end
