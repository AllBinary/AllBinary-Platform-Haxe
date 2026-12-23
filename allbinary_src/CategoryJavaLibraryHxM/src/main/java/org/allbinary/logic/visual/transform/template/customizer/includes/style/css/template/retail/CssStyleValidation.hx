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
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.validate.Validation;
import org.allbinary.logic.control.validate.ValidationInterface;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.visual.dhtml.style.StyleData;
import org.allbinary.logic.visual.dhtml.style.StylesData;
import org.allbinary.logic.visual.dhtml.style.StylesValidationFactory;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class CssStyleValidation extends Validation implements DomNodeInterface {
    public var logUtil : LogUtil;
    public var cssStyleElementVector : BasicArrayList;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(CssStyleValidation);
        if (args.length == 0) {
            super();
        this.logUtil = LogUtil.getInstance();
            this._newCssStyleValidation0();
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Document" : (args[0] == null || Std.isOfType(args[0], Document)))) {
            final document : Document = args[0];
            super();
        this.logUtil = LogUtil.getInstance();
            this._newCssStyleValidation1(document);
        }
        else if (args.length == 1) {
            final hashMap : HashMap<Dynamic, Dynamic> = args[0];
            super();
        this.logUtil = LogUtil.getInstance();
            this._newCssStyleValidation2(hashMap);
        }
    }

    private function _newCssStyleValidation0() : Void {
        this.cssStyleElementVector = new BasicArrayListD();
    }

    private function _newCssStyleValidation1(document : Document) : Void {
        this.cssStyleElementVector = StylesValidationFactory.getInstance().getInstanceFor(document);
    }

    private function _newCssStyleValidation2(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.cssStyleElementVector = StylesValidationFactory.getInstance(hashMap);
    }

    public override function isValid_() : Null<Bool> {
        try {
            var isValid : Null<Bool> = true;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            var size : Int = this.cssStyleElementVector.size();
            for (i in 0...size) {
                var styleValidationInterface : ValidationInterface = (cast this.cssStyleElementVector.get(i) : ValidationInterface);
                if (!jre.lang.JavaObject.booleanValue(styleValidationInterface.isValid())) {
                    isValid = false;
                }
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("End: " + isValid, this, this.commonStrings.IS_VALID);
            }
            return isValid;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
    }

    public override function validationInfo_() : String {
        try {
            var stringBuffer : StringMaker = new StringMaker();
            return Std.string(stringBuffer);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
        }
    }

    public override function toValidationInfoDoc() : Document {
        return null;
    }

    public override function toValidationInfoNode(document : Document) : Node {
        return null;
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var node : Node = document.createElement(StylesData.getInstance().NAME);
        var styleNode : Node = document.createElement(StyleData.getInstance().NAME);
        node.appendChild(styleNode);
        var size : Int = this.cssStyleElementVector.size();
        for (i in 0...size) {
            var styleDomNodeInterface : DomNodeInterface = (cast this.cssStyleElementVector.get(i) : DomNodeInterface);
            styleNode.appendChild(styleDomNodeInterface.toXmlNode(document));
        }
        return node;
    }

}

