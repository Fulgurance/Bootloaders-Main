class Target < ISM::Software

    def build
        super

        runMakeCommand( arguments: "ERRORS=",
                    path:       inSourceBuildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)
    end

end
