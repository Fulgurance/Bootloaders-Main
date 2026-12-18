class Target < ISM::Software

    def build
        super

        makeSource( arguments: "ERRORS=",
                    path:       buildDirectoryPath)
    end
    
    def prepareInstallation
        super

        makeSource( arguments:  "DESTDIR=#{builtSoftwareDirectoryPath}/#{rootPath} install",
                    path:       buildDirectoryPath)
    end

end
