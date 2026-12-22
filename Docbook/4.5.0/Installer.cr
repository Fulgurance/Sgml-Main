class Target < ISM::Software

    def prepareInstallation
        super

        (0..55).each do |value|
            deleteFileLine(path: "#{buildPath}/docbook.cat",lineNumber: 58)
        end

        createDirectory(path: "#{stagedPath}usr/share/sgml/docbook/sgml-dtd-4.5")

        copyFile(   path: "#{buildPath}/docbook.cat",
                    targetPath: "#{stagedPath}usr/share/sgml/docbook/sgml-dtd-4.5/catalog")

        copyFile(   path: "#{buildPath}/*.dtd",
                    targetPath: "#{stagedPath}usr/share/sgml/docbook/sgml-dtd-4.5/")

        copyFile(   path: "#{buildPath}/*.mod",
                    targetPath: "#{stagedPath}usr/share/sgml/docbook/sgml-dtd-4.5/")

        copyFile(   path: "#{buildPath}/*.dcl",
                    targetPath: "#{stagedPath}usr/share/sgml/docbook/sgml-dtd-4.5/")
    end

    def install
        super

        runInstallCatalogCommand(arguments: "--add                              \
                                            /etc/sgml/sgml-docbook-dtd-4.5.cat  \
                                            /usr/share/sgml/docbook/sgml-dtd-4.5/catalog")

        runInstallCatalogCommand(arguments: "--add                              \
                                            /etc/sgml/sgml-docbook-dtd-4.5.cat  \
                                            /etc/sgml/sgml-docbook.cat")
    end

end
