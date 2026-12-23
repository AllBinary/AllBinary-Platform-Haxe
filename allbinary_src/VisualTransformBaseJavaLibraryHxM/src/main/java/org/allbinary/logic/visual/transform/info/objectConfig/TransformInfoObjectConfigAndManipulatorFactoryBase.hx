/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary.logic.visual.transform.info.objectConfig;

import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.string.CommonStrings;
import org.w3c.dom.Document;

class TransformInfoObjectConfigAndManipulatorFactoryBase implements TransformInfoObjectConfigAndManipulatorFactoryInterface {
    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], AbeClientInformationInterface)) && (args[1] == null || Std.isOfType(args[1], TransformInfoInterface)) && (args[2] == null || Std.isOfType(args[2], AbPath))) {
            return this.getInstanceFor_AbeClientInformationInterface_TransformInfoInterface_AbPath(args[0], args[1], args[2]);
        }
        if (args.length == 2) {
            return this.getInstanceFor_AbeClientInformationInterface_TransformInfoInterface(args[0], args[1]);
        }
        if (args.length == 3) {
            return this.getInstanceFor_AbeClientInformationInterface_TransformInfoInterface_Document(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception
    public function getInstanceFor_AbeClientInformationInterface_TransformInfoInterface_AbPath(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface, objectConfigFileAbPath : AbPath) : TransformInfoObjectConfigInterface {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function getInstanceFor_AbeClientInformationInterface_TransformInfoInterface(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface) : TransformInfoObjectConfigInterface {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function getInstanceFor_AbeClientInformationInterface_TransformInfoInterface_Document(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface, document : Document) : TransformInfoObjectConfigInterface {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

