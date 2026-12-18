class Target < ISM::Software

    def build
        super

        makeSource( arguments:  "EFIDIR=\"#{systemName}\" EFI_LOADER=grubx64.efi",
                    path:       buildDirectoryPath)
    end
    
    def prepareInstallation
        super

        makeSource( arguments:  "DESTDIR=#{builtSoftwareDirectoryPath}/#{rootPath} install EFIDIR=#{systemName}",
                    path:       buildDirectoryPath)
    end

end
