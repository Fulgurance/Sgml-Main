class Target < ISM::Software

    def prepare
        super

        runAutoreconfCommand(   arguments:  "-f -i",
                                path:       buildPath)
    end

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr  \
                                 --sysconfdir=/etc",
                     path: buildPath)
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} docdir=/usr/share/doc install",
                    path:       buildPath)
    end

end
