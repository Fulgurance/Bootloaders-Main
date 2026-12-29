class Target < ISM::Software
    
    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr          \
                                 --sysconfdir=/etc       \
                                 --disable-documentation \
                                 --systemdsystemunitdir=no",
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

        deleteDirectory(path: "#{stagedPath}no")

        dracutconfData = <<-CODE
        hostonly="yes"
        install_items+=" /lib/elogind/elogind-uaccess-command /usr/lib/libgcc_s.so.1 "
        CODE
        writeFile(path: "#{stagedPath}/etc/dracut.conf",data: dracutconfData)
    end

end
