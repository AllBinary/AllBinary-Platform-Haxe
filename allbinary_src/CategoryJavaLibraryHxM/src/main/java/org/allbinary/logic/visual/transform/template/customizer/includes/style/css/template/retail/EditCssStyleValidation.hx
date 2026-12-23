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
package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail;

import jre.util.HashMap;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.logic.control.validate.ValidationInterface;
import org.allbinary.logic.visual.dhtml.style.StyleData;
import org.allbinary.logic.visual.dhtml.style.StylesData;
import org.allbinary.logic.visual.dhtml.style.color.ColorsView;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

class EditCssStyleValidation extends CssStyleValidation implements ValidationInterface implements DomNodeInterface {
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(EditCssStyleValidation);
        if (args.length == 0) {
            super();
            this._newEditCssStyleValidation0();
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Document" : (args[0] == null || Std.isOfType(args[0], Document)))) {
            final document : Document = args[0];
            super(document);
            this._newEditCssStyleValidation1(document);
        }
        else if (args.length == 1) {
            final hashMap : HashMap<Dynamic, Dynamic> = args[0];
            super(hashMap);
            this._newEditCssStyleValidation2(hashMap);
        }
    }

    private function _newEditCssStyleValidation0() : Void {
    }

    private function _newEditCssStyleValidation1(document : Document) : Void {
    }

    private function _newEditCssStyleValidation2(hashMap : HashMap<Dynamic, Dynamic>) : Void {
    }

    public override function isValid_() : Null<Bool> {
        return super.isValid_();
    }

    public override function validationInfo_() : String {
        return super.validationInfo_();
    }

    public override function toValidationInfoDoc() : Document {
        return null;
    }

    public override function toValidationInfoNode(document : Document) : Node {
        return null;
    }

    // throws Exception
    public override function toXmlNode(document : Document) : Node {
        var node : Node = document.createElement(StylesData.getInstance().NAME);
        var styleNode : Node = document.createElement(StyleData.getInstance().NAME);
        node.appendChild(styleNode);
        styleNode.appendChild(new ColorsView().toXmlNode(document));
        var size : Int = this.cssStyleElementVector.size();
        for (i in 0...size) {
            var styleDomNodeInterface : DomNodeInterface = (cast cssStyleElementVector.get(i) : DomNodeInterface);
            styleNode.appendChild(styleDomNodeInterface.toXmlNode(document));
        }
        return node;
    }

}

