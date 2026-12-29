class Target < ISM::Software

    def prepareInstallation
        super

        (0..55).each do |value|
            deleteFileLine(path: "#{inSourceBuildPath}/docbook.cat",lineNumber: 58)
        end

        createDirectory(path: "#{stagedPath}usr/share/sgml/docbook/sgml-dtd-4.5")

        copyFile(   path: "#{inSourceBuildPath}/docbook.cat",
                    targetPath: "#{stagedPath}usr/share/sgml/docbook/sgml-dtd-4.5/catalog")

        copyFile(   path: "#{inSourceBuildPath}/*.dtd",
                    targetPath: "#{stagedPath}usr/share/sgml/docbook/sgml-dtd-4.5/")

        copyFile(   path: "#{inSourceBuildPath}/*.mod",
                    targetPath: "#{stagedPath}usr/share/sgml/docbook/sgml-dtd-4.5/")

        copyFile(   path: "#{inSourceBuildPath}/*.dcl",
                    targetPath: "#{stagedPath}usr/share/sgml/docbook/sgml-dtd-4.5/")
    end

end
