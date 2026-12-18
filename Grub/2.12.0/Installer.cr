class Target < ISM::Software
    
    def configure
        super

        configureSource(arguments:  "--prefix=/usr                                          \
                                    --sysconfdir=/etc                                       \
                                    --disable-efiemu                                        \
                                    #{option("FreeType") ? "--enable-grub-mkfont" : ""}     \
                                    #{option("Efibootmgr") ? "--with-platform=efi" : ""}    \
                                    --disable-werror",
                        path:       buildDirectoryPath)
    end
    
    def build
        super

        makeSource(path: buildDirectoryPath)
    end
    
    def prepareInstallation
        super

        makeSource( arguments:  "DESTDIR=#{builtSoftwareDirectoryPath}#{rootPath} install",
                    path:       buildDirectoryPath)

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}usr/share/bash-completion/completions")

        moveFile(   "#{builtSoftwareDirectoryPath}#{rootPath}etc/bash_completion.d/grub",
                    "#{builtSoftwareDirectoryPath}#{rootPath}usr/share/bash-completion/completions/grub")
    end

    def install
        super(stripFiles: false)
    end

end
