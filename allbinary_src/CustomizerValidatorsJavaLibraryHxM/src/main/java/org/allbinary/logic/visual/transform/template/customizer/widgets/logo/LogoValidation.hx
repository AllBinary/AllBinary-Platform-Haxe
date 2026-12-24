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
package org.allbinary.logic.visual.transform.template.customizer.widgets.logo;

import jre.util.HashMap;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.http.request.HttpRequestUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.validate.Validation;
import org.allbinary.logic.io.file.FileData;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.apache.commons.fileupload.FileItem;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class LogoValidation extends Validation implements DomNodeInterface {
    public var logUtil : LogUtil;
    private var logoFileItem : FileItem = null;
    private var logoAbPath : AbPath;
    private var logoFile : String;
    private var isFile : Bool;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(LogoValidation);
        if (args.length == 0) {
            super();
        this.logUtil = LogUtil.getInstance();
            this._newLogoValidation0();
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Node" : (args[0] == null || Std.isOfType(args[0], Node)))) {
            final node : Node = args[0];
            super();
        this.logUtil = LogUtil.getInstance();
            this._newLogoValidation1(node);
        }
        else if (args.length == 1) {
            final hashMap : HashMap<Dynamic, Dynamic> = args[0];
            super();
        this.logUtil = LogUtil.getInstance();
            this._newLogoValidation2(hashMap);
        }
    }

    private function _newLogoValidation0() : Void {
        this.isFile = false;
        this.logoAbPath = null;
        this.logoFile = null;
    }

    private function _newLogoValidation1(node : Node) : Void {
        this.isFile = false;
        this.logoAbPath = new AbPath(DomSearchHelper.getNode(LogoData.getInstance().IMAGEPATH, node.getChildNodes()).getNodeValue(), StringUtil.getInstance().EMPTY_STRING);
        this.logoFile = DomSearchHelper.getNode(LogoData.getInstance().IMAGEFILENAME, node.getChildNodes()).getNodeValue();
    }

    private function _newLogoValidation2(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.isFile = true;
        this.getFormData(hashMap);
    }

    // throws Exception
    public function getFormData(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.logoFileItem = (cast hashMap.get(LogoData.getInstance().IMAGE) : FileItem);
        this.logoAbPath = new AbPath((cast hashMap.get(LogoData.getInstance().IMAGEPATH) : String), StringUtil.getInstance().EMPTY_STRING);
        if (this.logoFileItem != null) {
            this.logoFile = HttpRequestUtil.getInstance().generateFileName(this.logoFileItem.getName());
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            var stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append("HashMap: ");
            stringBuffer.append(Std.string(hashMap));
            stringBuffer.append("\nLogoFileName: ");
            stringBuffer.append(this.logoFile);
            this.logUtil.putF(Std.string(stringBuffer), this, "getFormData()");
        }
    }

    public override function isValid_() : Null<Bool> {
        try {
            var valid : Null<Bool> = true;
            var fileData : FileData = FileData.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("LogoValidation", this, this.commonStrings.IS_VALID);
            }
            if (!StringValidationUtil.getInstance().isValidRequired(Std.string(this.logoAbPath), 0, 512)) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    this.logUtil.putF("logoPath is invalid: " + Std.string(this.logoAbPath), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            if (!StringValidationUtil.getInstance().isValidRequired(this.logoFile, fileData.MINLEN, fileData.MAXLEN)) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    this.logUtil.putF("logoFile is invalid: " + this.logoFile, this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            if (this.isFile) {
                if (this.logoFileItem == null) {
                    return false;
                }
                if (this.logoFileItem.getSize() > fileData.MAXIMAGEFILESIZE || this.logoFileItem.getSize() < fileData.MINIMAGEFILESIZE) {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                        this.logUtil.putF("Image File Is Not The Right Size. " + jre.lang.JavaField.text(fileData.MINIMAGEFILESIZE) + "< > " + jre.lang.JavaField.text(fileData.MAXIMAGEFILESIZE), this, this.commonStrings.IS_VALID);
                    }
                    return false;
                }
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("Logo Validation: " + valid, this, this.commonStrings.IS_VALID);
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
            stringBuffer.append("Logo is not valid.");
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

    public function toHashMap() : HashMap<Dynamic, Dynamic> {
        final stringUtil : StringUtil = StringUtil.getInstance();
        final hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(LogoData.getInstance().IMAGE, stringUtil.EMPTY_STRING);
        if (this.logoFile != null) {
            hashMap.put(LogoData.getInstance().IMAGEPATH, Std.string(this.logoAbPath));
            hashMap.put(LogoData.getInstance().IMAGEFILENAME, this.logoFile);
        } else {
            hashMap.put(LogoData.getInstance().IMAGEPATH, null);
            hashMap.put(LogoData.getInstance().IMAGEFILENAME, this.logoFile);
        }
        return hashMap;
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var hashMap : HashMap<Dynamic, Dynamic> = this.toHashMap();
        return ModDomHelper.createNameValueNodes(document, LogoData.getInstance().NAME, hashMap);
    }

    // throws Exception
    public function processLogoFile() : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            var stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append("Processing logoFile: ");
            stringBuffer.append(Std.string(this.logoAbPath));
            stringBuffer.append(this.logoFile);
            this.logUtil.putF(Std.string(stringBuffer), this, "processLogoFile()");
        }
        new LogoImageFileUtil(this.logoAbPath, this.logoFile).saveFiles(this.logoFileItem);
    }

}

