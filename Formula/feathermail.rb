class Feathermail < Formula
  desc "Local mail catcher for development and tests"
  homepage "https://feathermail.cloo-gmbh.de"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cloogmbh/feathermail/releases/download/v0.2.0/feathermail-aarch64-apple-darwin.tar.gz"
      sha256 "2477f002830466f2adbe7f7f817cd1865f4dbd489fdb5d95b6b14ce964567f4a"
    end
    on_intel do
      url "https://github.com/cloogmbh/feathermail/releases/download/v0.2.0/feathermail-x86_64-apple-darwin.tar.gz"
      sha256 "3a3e50a1d0add3dc2ebbc8cafa03809496eadd4e5d3905e58450281c809b1f54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cloogmbh/feathermail/releases/download/v0.2.0/feathermail-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3b519cd89afb20bb479e314adec330a9559d72c77e39d9d7cb97b65926375a49"
    end
    on_intel do
      url "https://github.com/cloogmbh/feathermail/releases/download/v0.2.0/feathermail-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7b7fad1158ac33a107cdea6c2a44f9b94cd5da04fffce84f229b7ad4bd4838cd"
    end
  end

  def install
    bin.install "feathermail"
  end

  service do
    run [opt_bin/"feathermail", "serve"]
    keep_alive true
    log_path var/"log/feathermail.log"
    error_log_path var/"log/feathermail.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/feathermail --version")
  end
end
