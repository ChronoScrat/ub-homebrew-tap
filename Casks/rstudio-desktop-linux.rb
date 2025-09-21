cask "rstudio-desktop-linux" do
    arch intel: "x86_64"
    os linux: "linux"

    version "2025.09.0-387"
    sha256 x86_64_linux: "958d59b9fa7c4b9e49bbe3803e25c5775dba982730397cd14191b479136f6201"

    url "https://download1.rstudio.org/electron/rhel9/x86_64/rstudio-#{version}-#{arch}-fedora.tar.gz"
    name "RStudio Desktop"
    desc "RStudio is an integrated development environment (IDE) for R"
    homepage "https://posit.co/products/open-source/rstudio"

    auto_updates true
    depends_on formula: "r"

    binary "rstudio/rstudio"
    artifact "rstudio/resources/app/rstudio.png",
             target: "#{Dir.home}/.local/share/icons/rstudio.png"
    
    preflight do
        extracted = Dir["#{staged_path}/rstudio-*"].first
        FileUtils.mv extracted, "#{staged_path}/rstudio"

        FileUtils.mkdir_p "#{Dir.home}/.local/share/applications"
        File.write("#{Dir.home}/.local/share/applications/rstudio.desktop", <<~EOS)
            [Desktop Entry]
            Name=RStudio
            Exec=bash -c "export PATH=$PATH:#{HOMEBREW_PREFIX}/bin; #{HOMEBREW_PREFIX}/bin/rstudio %F"
            Icon=#{Dir.home}/.local/share/icons/rstudio.png
            Type=Application
            StartupNotify=false
            StartupWMClass=RStudio
            Terminal=false
            Categories=Development;IDE;
            MimeType=text/x-r-source;text/x-r;text/x-R;text/x-r-doc;text/x-r-sweave;text/x-quarto-markdown;text/x-r-html;text/x-r-markdown;text/x-r-presentation;text/x-r-history;text/x-r-profile;application/x-r-data;application/x-r-project;
        EOS
    end
end