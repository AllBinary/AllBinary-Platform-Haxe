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
package org.allbinary.logic.visual.transform.info.objectConfig;

import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.w3c.dom.Document;

class OverrideStoreTransformInfoObjectConfig extends GenericStoreTransformInfoObjectConfig {
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(OverrideStoreTransformInfoObjectConfig);
        if (args.length == 2) {
            final abeClientInformation : AbeClientInformationInterface = args[0];
            final transformInfoInterface : TransformInfoInterface = args[1];
            super(abeClientInformation, transformInfoInterface);
            this._newOverrideStoreTransformInfoObjectConfig0(abeClientInformation, transformInfoInterface);
        }
        else if (args.length == 3) {
            final abeClientInformation : AbeClientInformationInterface = args[0];
            final transformInfoInterface : TransformInfoInterface = args[1];
            final document : Document = args[2];
            super(abeClientInformation, transformInfoInterface, document);
            this._newOverrideStoreTransformInfoObjectConfig1(abeClientInformation, transformInfoInterface, document);
        }
        else if (args.length == 4) {
            final abeClientInformation : AbeClientInformationInterface = args[0];
            final transformInfoInterface : TransformInfoInterface = args[1];
            final name : String = args[2];
            final type : String = args[3];
            super(abeClientInformation, transformInfoInterface, name, type);
            this._newOverrideStoreTransformInfoObjectConfig2(abeClientInformation, transformInfoInterface, name, type);
        }
    }

    private function _newOverrideStoreTransformInfoObjectConfig0(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface) : Void {
    }

    private function _newOverrideStoreTransformInfoObjectConfig1(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface, document : Document) : Void {
        this.setDocument(this.generate(this.toXmlDoc()));
    }

    private function _newOverrideStoreTransformInfoObjectConfig2(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface, name : String, type : String) : Void {
        this.setDocument(this.generate(this.toXmlDoc()));
    }

    // throws Exception
    public override function generate_Document(objectConfigDocument : Document) : Document {
        var newObjectConfigDocument : Document = super.generate_Document(objectConfigDocument);
        return newObjectConfigDocument;
    }

}

