class Target < ISM::Software

    def build
        super

        runMakeCommand( arguments:  "EFIDIR=\"#{systemName}\" EFI_LOADER=grubx64.efi",
                    path:       buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install EFIDIR=#{systemName}",
                    path:       buildPath)
    end

end
