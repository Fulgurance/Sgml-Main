class Target < ISM::Software

    def prepare
        super

        runAutoreconfCommand(   arguments:  "-f -i",
                                path:       buildPath)
    end
    
    def configure
        super

        runConfigureCommand(arguments:  "--prefix=/usr  \
                                    --sysconfdir=/etc",
                        path:       buildPath)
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

    def install
        super

        if pathExists?(path: "/etc/sgml/catalog", type: :target)
            runInstallCatalogCommand(arguments: "--remove   \
                                                /etc/sgml/sgml-ent.cat  \
                                                /usr/share/sgml/sgml-iso-entities-8879.1986/catalog")

            runInstallCatalogCommand(arguments: "--remove                   \
                                                /etc/sgml/sgml-docbook.cat  \
                                                /etc/sgml/sgml-ent.cat")
        end

        runInstallCatalogCommand(arguments: "--add                  \
                                            /etc/sgml/sgml-ent.cat  \
                                            /usr/share/sgml/sgml-iso-entities-8879.1986/catalog")

        runInstallCatalogCommand(arguments: "--add                      \
                                            /etc/sgml/sgml-docbook.cat  \
                                            /etc/sgml/sgml-ent.cat")
    end

end
