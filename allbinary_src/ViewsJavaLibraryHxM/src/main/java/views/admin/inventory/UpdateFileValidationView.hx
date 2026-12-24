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
package views.admin.inventory;

import org.allbinary.business.context.modules.storefront.StoreFrontFactory;
import org.allbinary.business.context.modules.storefront.StoreFrontInterface;
import org.allbinary.business.user.commerce.inventory.item.BasicItemData;
import org.allbinary.business.user.commerce.inventory.item.BasicItemValidation;
import org.allbinary.business.user.commerce.money.MoneyException;
import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity;
import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory;
import org.allbinary.globals.GLOBALS2;
import org.allbinary.globals.URLGLOBALS;
import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.validate.ValidationComponentInterface;
import org.allbinary.logic.io.file.AbFile;
import org.allbinary.logic.io.file.FileData;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import org.apache.commons.fileupload.FileItem;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class UpdateFileValidationView extends InventoryItemView implements ValidationComponentInterface {
    public final logUtil_UpdateFileValidationView : LogUtil;
    private static final UPDATEPRODUCT : String = CommonStrings.getInstance().UPDATE;
    public function new(transformInfoInterface : TransformInfoInterface) {
        super(transformInfoInterface);
        this.logUtil_UpdateFileValidationView = LogUtil.getInstance();
    }

    public function isValid(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.isValid_();
        }
        if (args.length == 2) {
            return this.isValid_String_long(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: isValid");
    }

    public function isValid_() : Null<Bool> {
        try {
            var command : String = (cast this.getRequestHashMap().get(GLOBALS2.ADMINCOMMAND) : String);
            if (command == null || Reflect.compare(command, UpdateFileValidationView.UPDATEPRODUCT) != 0) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    this.logUtil_UpdateFileValidationView.putF("Invalid AdminCommand=" + command, this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            if (new BasicItemValidation(this.itemInterface).isValid() == false) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    this.logUtil_UpdateFileValidationView.putF("BasicItem is not valid", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            var storeFrontInterface : StoreFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName());
            var stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append(URLGLOBALS.getWebappPath());
            stringBuffer.append(storeFrontInterface.getCurrentHostNamePath());
            stringBuffer.append(this.itemInterface.getCategory());
            var fullCategory : String = Std.string(stringBuffer);
            var categoryFile : AbFile = AbFile.createAbFile(fullCategory);
            if (!categoryFile.isDirectory()) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    this.logUtil_UpdateFileValidationView.putF("Category Does Not Exist: " + fullCategory, this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            var inventoryEntity : InventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance();
            if (inventoryEntity.getItem(this.itemInterface.getId()) == null) {
                return false;
            }
            var anyType : Any = this.getRequestHashMap().get(basicItemData.IMAGE);
            if (HttpFileUploadUtil.getInstance().isValid(anyType)) {
                var fileItem : FileItem = (cast anyType : FileItem);
                var size : haxe.Int64 = fileItem.getSize();
                var fileName : String = fileItem.getName();
                HttpFileUploadUtil.log(fileItem);
                if (this.isValid_String_long(fileName, size) == false) {
                    return false;
                }
            }
            return true;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil_UpdateFileValidationView.put("Exception in validation", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
    }

    public function toValidationInfoDoc() : Document {
        return null;
    }

    public function toValidationInfoNode(document : Document) : Node {
        return null;
    }

    public function validationInfo(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.validationInfo_();
        }
        if (args.length == 4) {
            this.validationInfo_StringMaker_String_String_long(args[0], args[1], args[2], args[3]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: validationInfo");
    }

    // throws Exception
    public function validationInfo_() : String {
        var stringBuffer : StringMaker = new StringMaker();
        var command : String = (cast this.getRequestHashMap().get(GLOBALS2.ADMINCOMMAND) : String);
        if (command == null || Reflect.compare(command, UpdateFileValidationView.UPDATEPRODUCT) != 0) {
            return CommonSeps.getInstance().SPACE;
        }
        stringBuffer.append(new BasicItemValidation(this.itemInterface).validationInfo());
        var storeFrontInterface : StoreFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName());
        var fullCategory : String = (cast URLGLOBALS.getWebappPath() : String) + storeFrontInterface.getCurrentHostNamePath() + this.itemInterface.getCategory();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_UpdateFileValidationView.putF("Category: " + fullCategory, this, "validationInfo()");
        }
        try {
            if (InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.itemInterface.getId()) == null) {
                stringBuffer.append("Item does not exist.<br>");
            }
        } catch (e : MoneyException) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil_UpdateFileValidationView.putF("Existing Item With MoneyException", this, "validationInfo()");
            }
        }
        var anyType : Any = this.getRequestHashMap().get(basicItemData.IMAGE);
        if (HttpFileUploadUtil.getInstance().isValid(anyType)) {
            var fileItem : FileItem = (cast anyType : FileItem);
            var size : haxe.Int64 = fileItem.getSize();
            var fileName : String = fileItem.getName();
            var fileItemFieldName : String = fileItem.getFieldName();
            this.validationInfo_StringMaker_String_String_long(stringBuffer, fileName, fileItemFieldName, size);
        }
        return Std.string(stringBuffer);
    }

    // throws Exception
    private function isValid_String_long(fileName : String, size : haxe.Int64) : Null<Bool> {
        var fileData : FileData = FileData.getInstance();
        if (size > fileData.MINIMAGEFILESIZE) {
            if (size < fileData.MAXIMAGEFILESIZE) {
                if (!StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)) {
                    return false;
                }
            } else {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    var stringBuffer : StringMaker = new StringMaker();
                    stringBuffer.append("File Size To Large: ");
                    stringBuffer.appendlong(size);
                    stringBuffer.append(">");
                    stringBuffer.appendint(jre.lang.JavaNumber.toInt(fileData.MAXIMAGEFILESIZE));
                    this.logUtil_UpdateFileValidationView.putF(Std.string(stringBuffer), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            this.processImageFiles();
        }
        return true;
    }

    private function validationInfo_StringMaker_String_String_long(stringBuffer : StringMaker, fileName : String, fileItemFieldName : String, size : haxe.Int64) : Void {
        var fileData : FileData = FileData.getInstance();
        if (size > fileData.MINIMAGEFILESIZE) {
            if (Reflect.compare(fileItemFieldName, basicItemData.IMAGE) == 0) {
                if (size < fileData.MAXIMAGEFILESIZE) {
                    if (!StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)) {
                        stringBuffer.append("FileName must be >");
                        stringBuffer.appendint(jre.lang.JavaNumber.toInt(fileData.MINLEN));
                        stringBuffer.append("and <");
                        stringBuffer.appendint(jre.lang.JavaNumber.toInt(fileData.MAXLEN));
                        stringBuffer.append("<br />");
                    }
                } else {
                    stringBuffer.append("Image File Is Not The Right Size. ");
                    stringBuffer.appendint(jre.lang.JavaNumber.toInt(fileData.MINIMAGEFILESIZE));
                    stringBuffer.append("< > ");
                    stringBuffer.appendint(jre.lang.JavaNumber.toInt(fileData.MAXIMAGEFILESIZE));
                    stringBuffer.append("<br />");
                }
            }
        }
    }

    // throws Exception
    public override function getTransformInfoInterface() : TransformInfoInterface {
        return super.getTransformInfoInterface();
    }

}

