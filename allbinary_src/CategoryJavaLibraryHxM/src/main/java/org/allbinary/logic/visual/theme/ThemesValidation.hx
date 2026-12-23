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
package org.allbinary.logic.visual.theme;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.control.validate.Validation;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

class ThemesValidation extends Validation implements DomNodeInterface {
    private var themeVector : BasicArrayList;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(ThemesValidation);
        if (args.length == 0) {
            super();
            this._newThemesValidation0();
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Node" : (args[0] == null || Std.isOfType(args[0], Node)))) {
            final node : Node = args[0];
            super();
            this._newThemesValidation1(node);
        }
        else if (args.length == 1) {
            final hashMap : HashMap<Dynamic, Dynamic> = args[0];
            super();
            this._newThemesValidation2(hashMap);
        }
    }

    private function _newThemesValidation0() : Void {
        this.themeVector = new BasicArrayListD();
    }

    private function _newThemesValidation1(node : Node) : Void {
    }

    private function _newThemesValidation2(hashMap : HashMap<Dynamic, Dynamic>) : Void {
    }

    public override function isValid_() : Null<Bool> {
        return true;
    }

    public override function validationInfo_() : String {
        return null;
    }

    public override function toValidationInfoDoc() : Document {
        return null;
    }

    public override function toValidationInfoNode(document : Document) : Node {
        return null;
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var node : Node = document.createElement(ThemesData.getInstance().NAME);
        var size : Int = this.themeVector.size();
        for (i in 0...size) {
            var themeDomNodeInterface : DomNodeInterface = (cast this.themeVector.get(i) : DomNodeInterface);
            node.appendChild(themeDomNodeInterface.toXmlNode(document));
        }
        return node;
    }

}

