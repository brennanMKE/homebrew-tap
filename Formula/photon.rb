class Photon < Formula
  desc "Web server for static sites and reverse proxying, with HTTP/1.1, HTTP/2 and HTTP/3"
  homepage "https://photon-http.sstools.co"
  version "0.1.2"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    url "https://github.com/brennanMKE/PhotonHTTP/releases/download/0.1.2/photon-0.1.2-macos-universal.tar.gz"
    sha256 "80bae385de37fb5a1e0bbd36dab9b35b290a0702293c0baa0f921411882750b4"
  end

  on_linux do
    on_intel do
      url "https://github.com/brennanMKE/PhotonHTTP/releases/download/0.1.2/photon-0.1.2-linux-x86_64.tar.gz"
      sha256 "c3584382f0bfebfd464f9d35eea234bcbfa7710c15d41166f8721e17d1184b99"
    end
    on_arm do
      url "https://github.com/brennanMKE/PhotonHTTP/releases/download/0.1.2/photon-0.1.2-linux-aarch64.tar.gz"
      sha256 "0a2707c7469b501a49846904315afcf1a479602218427156cb3ae02e493cc05b"
    end
  end

  def install
    bin.install "photon"
    doc.install "README.md"
    # The config `brew services` runs (#0263). Homebrew keeps an edited one on upgrade.
    (buildpath/"http-config.json").write <<~JSON
      {
        "host": "127.0.0.1",
        "port": 8080,
        "root": "#{var}/www/photon",
        "statusFile": "#{var}/run/photon/status.json"
      }
    JSON
    (etc/"photon").install "http-config.json"
    (var/"log").mkpath
    site = var/"www/photon"
    unless site.exist?
      site.mkpath
      (site/"index.html").write "<!DOCTYPE html>\n<title>photon</title>\n<h1>photon is running</h1>\n"
    end
  end

  service do
    run [opt_bin/"photon", "--config", etc/"photon/http-config.json"]
    keep_alive successful_exit: false
    log_path var/"log/photon.log"
    error_log_path var/"log/photon.log"
  end

  def caveats
    <<~EOS
      `brew services start photon` serves #{var}/www/photon on http://127.0.0.1:8080
      with the config #{etc}/photon/http-config.json
    EOS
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
