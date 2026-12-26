class Belfry < Formula
  desc "Command-line client for Belfry terminal servers"
  homepage "https://belfry.sstools.co"
  url "https://belfry.sstools.co/downloads/belfry-cli-0.4.4.zip"
  sha256 "6e0252d9da42c4e1e1baa4adecf9d18a2c1ac970d8bdfad7041ca75f7dbe2456"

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
