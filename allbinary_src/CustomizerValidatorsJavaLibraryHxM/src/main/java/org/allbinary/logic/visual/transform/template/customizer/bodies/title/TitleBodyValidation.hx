/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 leIIgal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package org.allbinary.logic.visual.transform.template.customizer.bodies.title;

import jre.util.HashMap;
import org.allbinary.data.tree.dom.DomData;
import org.allbinary.data.tree.dom.DomNodeHelper;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlData;
import org.allbinary.logic.control.validate.Validation;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData;
import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData;
import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleNotRequiredValidation;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class TitleBodyValidation extends Validation implements DomNodeInterface {
    public var logUtil : LogUtil;
    private var body : String;
    private var titleValidation : TitleNotRequiredValidation;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(TitleBodyValidation);
        if (args.length == 0) {
            super();
        this.logUtil = LogUtil.getInstance();
            this._newTitleBodyValidation0();
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Document" : (args[0] == null || Std.isOfType(args[0], Document)))) {
            final document : Document = args[0];
            super();
        this.logUtil = LogUtil.getInstance();
            this._newTitleBodyValidation1(document);
        }
        else if (args.length == 1) {
            final hashMap : HashMap<Dynamic, Dynamic> = args[0];
            super();
        this.logUtil = LogUtil.getInstance();
            this._newTitleBodyValidation2(hashMap);
        }
    }

    private function _newTitleBodyValidation0() : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        final stringUtil : StringUtil = StringUtil.getInstance();
        this.body = stringUtil.EMPTY_STRING;
        this.titleValidation = new TitleNotRequiredValidation();
    }

    private function _newTitleBodyValidation1(document : Document) : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, "Constructor(document)");
        }
        var nodeList : NodeList = document.getElementsByTagName(BodyData.getInstance().NAME);
        for (index in 0...nodeList.getLength()) {
            var aBodyNode : Node = nodeList.item(index);
            var aBodyValueNode : Node = DomSearchHelper.getNode(DomData.VALUE, aBodyNode.getChildNodes());
            this.body = DomNodeHelper.getTextNodeValue(aBodyValueNode);
            var titleNode : Node = DomSearchHelper.getNode(TitleData.getInstance().NAME, aBodyNode.getChildNodes());
            this.titleValidation = new TitleNotRequiredValidation(titleNode);
            if (index > 1) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    this.logUtil.putF("To Many Body Nodes", this, this.commonStrings.CONSTRUCTOR);
                }
            }
        }
    }

    private function _newTitleBodyValidation2(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF(this.commonStrings.START, this, "Constructor(hashmap)");
        }
        this.getFormData(hashMap);
    }

    // throws Exception
    public function getFormData(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.body = (cast hashMap.get(BodyData.getInstance().NAME) : String);
        this.titleValidation = new TitleNotRequiredValidation(hashMap);
    }

    public override function isValid_() : Null<Bool> {
        try {
            var isValid : Null<Bool> = true;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("TitleBodyValidation", this, this.commonStrings.IS_VALID);
            }
            if (!StringValidationUtil.getInstance().isValidNotRequired(this.body, BodyData.getInstance().MIN, AbSqlData.MAXBLOB)) {
                isValid = false;
            }
            if (!jre.lang.JavaObject.booleanValue(this.titleValidation.isValid())) {
                isValid = false;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("TitleBodyValidation: " + isValid, this, this.commonStrings.IS_VALID);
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
            {
                stringBuffer.append("Error: Data submitted is < ");
                stringBuffer.appendint(jre.lang.JavaNumber.toInt(BodyData.getInstance().MIN));
                stringBuffer.append(" or > ");
                stringBuffer.appendint(jre.lang.JavaNumber.toInt(AbSqlData.MAXBLOB));
            }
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
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF("Title Body: " + this.body, this, "toXmlNode(document)");
        }
        var node : Node = ModDomHelper.createNameValueNodes(document, BodyData.getInstance().NAME, this.body);
        node.appendChild(this.titleValidation.toXmlNode(document));
        return node;
    }

}

