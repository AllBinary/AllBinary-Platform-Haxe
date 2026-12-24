/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package org.allbinary.business.user.modules.configuration;

import org.allbinary.business.user.role.UserRole;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.data.tree.dom.document.DomDocumentHelper;
import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS;
import org.allbinary.globals.URLGLOBALS;
import org.allbinary.logic.control.crypt.file.CryptFileReader;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.io.path.AbPathData;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

class UserConfigurationInterfaceFactory {
    private static final configurationName : String = "DefaultUserConfiguration";
    public function new() {
    }

    public static function getInstance(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], Document))) {
            return UserConfigurationInterfaceFactory.getInstance_Document(args[0]);
        }
        if (args.length == 1) {
            return UserConfigurationInterfaceFactory.getInstance_UserRole(args[0]);
        }
        if (args.length == 0) {
            return UserConfigurationInterfaceFactory.getInstance_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception
    public static function getInstance_Document(document : Document) : UserConfigurationInterface {
        var configurationNode : Node = DomSearchHelper.getNode(UserConfigurationData.NAME, document.getChildNodes());
        return (cast new UserConfigurationView(configurationNode).getUserConfigurationInterface() : UserConfigurationInterface);
    }

    // throws Exception
    public static function getInstance_UserRole(userRole : UserRole) : UserConfigurationInterface {
        var abPath : AbPath = new AbPath(URLGLOBALS.getMainPath() + FREEBLISKET_PATH_GLOBALS.getInstance().USERCONFIGURATIONPATH, jre.lang.JavaField.text(UserConfigurationInterfaceFactory.configurationName) + Std.string(userRole) + jre.lang.JavaField.text(AbPathData.getInstance().EXTENSION_SEP) + jre.lang.JavaField.text(UserConfigurationData.UNCRYPTED_EXTENSION));
        var documentString : String = new CryptFileReader(UserConfigurationData.UNCRYPTED_EXTENSION, UserConfigurationData.ENCRYPTED_EXTENSION).get(abPath);
        var document : Document = DomDocumentHelper.create(documentString);
        return UserConfigurationInterfaceFactory.getInstance(document);
    }

    // throws Exception
    public static function getInstance_() : UserConfigurationInterface {
        return new UserConfiguration();
    }

}

