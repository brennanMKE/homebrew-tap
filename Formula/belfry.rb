class Belfry < Formula
  desc "Command-line client for Belfry terminal servers"
  homepage "https://belfry.sstools.co"
  url "https://belfry.sstools.co/downloads/belfry-cli-0.4.0.zip"
  sha256 "0ef6acc6e21b2c523998a6b66fd0c31fef7be15ca6283d1606ff53e04b359569"

  livecheck do
    url "https://belfry.sstools.co/downloads/belfry-cli.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sequoia

  def install
    bin.install "belfry"
  end

  test do
    assert_match "belfry #{version}", shell_output("#{bin}/belfry --version")
  end
end
