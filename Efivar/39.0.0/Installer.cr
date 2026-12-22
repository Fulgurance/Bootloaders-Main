class Target < ISM::Software

    def build
        super

        runMakeCommand( arguments: "ERRORS=",
                    path:       buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
