class Belfry < Formula
  desc "Command-line client for Belfry terminal servers"
  homepage "https://belfry.sstools.co"
  url "https://belfry.sstools.co/downloads/belfry-cli-0.3.0.zip"
  version "0.3.0"
  sha256 "43e5b1c7284f73ad4f145bda45adf7bfbf58a2cd4a6bdf7785db7959e8027fab"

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
