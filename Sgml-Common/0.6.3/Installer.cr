class Target < ISM::Software

    def prepare
        super

        runAutoreconfCommand(   arguments:  "-f -i",
                                path:       sourcePath)
    end

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr  \
                                 --sysconfdir=/etc",
                     path: inSourceBuildPath)
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} docdir=/usr/share/doc install",
                    path:       inSourceBuildPath)
    end

end
