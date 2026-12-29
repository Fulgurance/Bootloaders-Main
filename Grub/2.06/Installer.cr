class Target < ISM::Software
    
    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                                          \
                                 --sysconfdir=/etc                                       \
                                 --disable-efiemu                                        \
                                 #{option(name: "FreeType") ? "--enable-grub-mkfont" : ""}     \
                                 #{option(name: "Efibootmgr") ? "--with-platform=efi" : ""}    \
                                 --disable-werror",
                     path: inSourceBuildPath)
    end
    
    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)

        createDirectory(path: "#{stagedPath}usr/share/bash-completion/completions")

        moveFile(   path: "#{stagedPath}etc/bash_completion.d/grub",
                    newPath: "#{stagedPath}usr/share/bash-completion/completions/grub")
    end

end
