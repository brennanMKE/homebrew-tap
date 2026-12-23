class Photon < Formula
  desc "Web server for static sites and reverse proxying, with HTTP/1.1, HTTP/2 and HTTP/3"
  homepage "https://photon-http.sstools.co"
  version "0.1.1"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    url "https://github.com/brennanMKE/PhotonHTTP/releases/download/0.1.1/photon-0.1.1-macos-universal.tar.gz"
    sha256 "c0aa138ed29abf1338a616fcd312dc357fc66860aa5520b9b36ab958c973cc15"
  end

  on_linux do
    on_intel do
      url "https://github.com/brennanMKE/PhotonHTTP/releases/download/0.1.1/photon-0.1.1-linux-x86_64.tar.gz"
      sha256 "42aec0edb5c98a0f018067ab435df4275fa52e9d7d0978e6ba7d110297d03df4"
    end
    on_arm do
      url "https://github.com/brennanMKE/PhotonHTTP/releases/download/0.1.1/photon-0.1.1-linux-aarch64.tar.gz"
      sha256 "59559af7f577e9cb4b7200fa8a7ae0983097383805d5d8944fdb990c3ced6fe7"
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
