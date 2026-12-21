class Photon < Formula
  desc "Web server for static sites and reverse proxying, with HTTP/1.1, HTTP/2 and HTTP/3"
  homepage "https://photon-http.sstools.co"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    url "https://github.com/brennanMKE/PhotonHTTP/releases/download/0.1.0/photon-0.1.0-macos-universal.tar.gz"
    sha256 "80bbcf3aa804e13457d13a8b9dee4b3059d47c31b53c8614c0fcf363001990a3"
  end

  on_linux do
    on_intel do
      url "https://github.com/brennanMKE/PhotonHTTP/releases/download/0.1.0/photon-0.1.0-linux-x86_64.tar.gz"
      sha256 "72e0d9475247d8cd8b42a85153cec49640c6a2247c6be6040ae01ad323445983"
    end
    on_arm do
      url "https://github.com/brennanMKE/PhotonHTTP/releases/download/0.1.0/photon-0.1.0-linux-aarch64.tar.gz"
      sha256 "2efc8f6ef1d0d5a1e5a454488c54dd7a7a91b84bc391fefd8d754ab184a2dd73"
    end
  end

  def install
    bin.install "photon"
    doc.install "README.md"
  end

  test do
    assert_equal "photon #{version}", shell_output("#{bin}/photon --version").strip
    (testpath/"site/index.html").write "hello from photon\n"
    port = free_port
    pid = spawn bin/"photon", "serve", testpath/"site", "--port", port.to_s
    begin
      sleep 2
      assert_equal "hello from photon\n", shell_output("curl -fsS http://127.0.0.1:#{port}/")
    ensure
      Process.kill("TERM", pid)
      Process.wait(pid)
    end
  end
end
