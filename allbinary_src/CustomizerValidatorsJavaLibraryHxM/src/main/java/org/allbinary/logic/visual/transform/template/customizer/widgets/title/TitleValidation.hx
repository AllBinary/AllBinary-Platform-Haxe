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
package org.allbinary.logic.visual.transform.template.customizer.widgets.title;

import jre.util.HashMap;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.validate.ValidationInterface;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringValidationUtil;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class TitleValidation extends TitleView implements ValidationInterface {
    public var logUtil_TitleValidation : LogUtil;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(TitleValidation);
        if (args.length == 0) {
            super();
        this.logUtil_TitleValidation = LogUtil.getInstance();
            this._newTitleValidation0();
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Node" : (args[0] == null || Std.isOfType(args[0], Node)))) {
            final node : Node = args[0];
            super(node);
        this.logUtil_TitleValidation = LogUtil.getInstance();
            this._newTitleValidation1(node);
        }
        else if (args.length == 1) {
            final hashMap : HashMap<Dynamic, Dynamic> = args[0];
            super(hashMap);
        this.logUtil_TitleValidation = LogUtil.getInstance();
            this._newTitleValidation2(hashMap);
        }
    }

    private function _newTitleValidation0() : Void {
    }

    private function _newTitleValidation1(node : Node) : Void {
    }

    private function _newTitleValidation2(hashMap : HashMap<Dynamic, Dynamic>) : Void {
    }

    public function isValid(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.isValid_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: isValid");
    }

    public function isValid_() : Null<Bool> {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil_TitleValidation.putF("TitleValidation", this, this.commonStrings.IS_VALID);
            }
            var valid : Null<Bool> = true;
            if (!StringValidationUtil.getInstance().isValidRequired(this.getTitle(), 1, TitleData.getInstance().MAXLEN)) {
                valid = false;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil_TitleValidation.putF("TitleValidation: " + valid, this, this.commonStrings.IS_VALID);
            }
            return valid;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_TitleValidation.put("Failed to validate form", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
    }

    public function validationInfo(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.validationInfo_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: validationInfo");
    }

    public function validationInfo_() : String {
        try {
            var stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append("Title is not valid.");
            return Std.string(stringBuffer);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_TitleValidation.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
        }
    }

    public function toValidationInfoDoc() : Document {
        return null;
    }

    public function toValidationInfoNode(document : Document) : Node {
        return null;
    }

}

