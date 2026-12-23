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
package org.allbinary.logic.visual.transform.template.customizer.page;

import jre.util.HashMap;
import org.allbinary.business.page.PageData;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.validate.Validation;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData;
import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleValidation;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class PageValidation extends Validation implements DomNodeInterface {
    public var logUtil : LogUtil;
    private var title : TitleValidation;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(PageValidation);
        if (args.length == 0) {
            super();
        this.logUtil = LogUtil.getInstance();
            this._newPageValidation0();
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Document" : (args[0] == null || Std.isOfType(args[0], Document)))) {
            final document : Document = args[0];
            super();
        this.logUtil = LogUtil.getInstance();
            this._newPageValidation1(document);
        }
        else if (args.length == 1) {
            final hashMap : HashMap<Dynamic, Dynamic> = args[0];
            super();
        this.logUtil = LogUtil.getInstance();
            this._newPageValidation2(hashMap);
        }
    }

    private function _newPageValidation0() : Void {
        this.title = new TitleValidation();
    }

    private function _newPageValidation1(document : Document) : Void {
        var node : Node = DomSearchHelper.getNode(TitleData.getInstance().NAME, document.getElementsByTagName(PageData.getInstance().NAME));
        this.title = new TitleValidation(node);
    }

    private function _newPageValidation2(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.getFormData(hashMap);
    }

    public function getFormData(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.title = new TitleValidation(hashMap);
    }

    public override function isValid_() : Null<Bool> {
        try {
            var valid : Null<Bool> = true;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("PageValidation", this, this.commonStrings.IS_VALID);
            }
            if (!jre.lang.JavaObject.booleanValue(this.title.isValid())) {
                valid = false;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("PageValidation: " + valid, this, this.commonStrings.IS_VALID);
            }
            return valid;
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
            if (!jre.lang.JavaObject.booleanValue(this.title.isValid())) {
                stringBuffer.append(this.title.validationInfo());
            }
            return Std.string(stringBuffer);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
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
        var node : Node = document.createElement(PageData.getInstance().NAME);
        node.appendChild(this.title.toXmlNode(document));
        return node;
    }

}

