cask "qshift" do
  version "0.1.0"

  on_macos do
    on_intel do
      url "https://github.com/uddeshya-world/qshift/releases/download/v#{version}/qshift_#{version}_darwin_amd64.tar.gz"
      sha256 "ef27b14e64fc2a08988e03d60e93736e497badc7b4d49b00025571567f55ad91"
    end
    on_arm do
      url "https://github.com/uddeshya-world/qshift/releases/download/v#{version}/qshift_#{version}_darwin_arm64.tar.gz"
      sha256 "cc4a0a72eaf0810acf74609321a2a3a26e19dbdb27f4bac8be8cdb6b3f6408a3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/uddeshya-world/qshift/releases/download/v#{version}/qshift_#{version}_linux_amd64.tar.gz"
      sha256 "e952fa6f16f9f749745ed354a0abb8196b446cc36ee0c59e20f04e29e3acd0fd"
    end
    on_arm do
      url "https://github.com/uddeshya-world/qshift/releases/download/v#{version}/qshift_#{version}_linux_arm64.tar.gz"
      sha256 "a120222b115ae1cdc0166563b4476fa3c59fab8b234cdb3cb4ced9470c1469d5"
    end
  end

  name "qshift"
  desc "Post-quantum readiness CLI: Chrome March 2027 P-256 CA check, hybrid ML-KEM TLS probe, CycloneDX CBOM"
  homepage "https://github.com/uddeshya-world/qshift"

  binary "qshift"

  postflight do
    if OS.mac?
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/qshift"]
    end
  end
end
