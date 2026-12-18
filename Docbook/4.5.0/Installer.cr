class Target < ISM::Software

    def prepareInstallation
        super

        (0..55).each do |value|
            fileDeleteLine("#{buildDirectoryPath}/docbook.cat",58)
        end

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}usr/share/sgml/docbook/sgml-dtd-4.5")

        copyFile(   "#{buildDirectoryPath}/docbook.cat",
                    "#{builtSoftwareDirectoryPath}#{rootPath}usr/share/sgml/docbook/sgml-dtd-4.5/catalog")

        copyFile(   "#{buildDirectoryPath}/*.dtd",
                    "#{builtSoftwareDirectoryPath}#{rootPath}usr/share/sgml/docbook/sgml-dtd-4.5/")

        copyFile(   "#{buildDirectoryPath}/*.mod",
                    "#{builtSoftwareDirectoryPath}#{rootPath}usr/share/sgml/docbook/sgml-dtd-4.5/")

        copyFile(   "#{buildDirectoryPath}/*.dcl",
                    "#{builtSoftwareDirectoryPath}#{rootPath}usr/share/sgml/docbook/sgml-dtd-4.5/")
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
