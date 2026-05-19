class Calculator < Formula
  desc "Calculator CLI"
  homepage "https://github.com/pmarques/calculator-cli"
  version "4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pmarques/calculator-cli/releases/download/v#{version}/calculator-darwin-arm64"
      sha256 "d691204f53cf29d54d28da3834826729f81a0831b8a29e598203a869065e7d5e"
    else
      url "https://github.com/pmarques/calculator-cli/releases/download/v#{version}/calculator-darwin-amd64"
      sha256 "992c42db24d79439a9b4ba63667cef553d55d9b929faa969c5a5a3ce527f0331"
    end
  end

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "calculator-darwin-#{arch}" => "calculator"

    # Remove the extended attribute that causes the "Operation not permitted" error
    system "xattr", "-c", bin/"calculator"
  end

  test do
    assert_predicate bin/"calculator", :exist?
  end
end
