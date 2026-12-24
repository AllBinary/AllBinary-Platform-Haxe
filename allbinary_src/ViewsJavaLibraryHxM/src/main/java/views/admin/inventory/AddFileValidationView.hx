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
import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory;
import org.allbinary.globals.GLOBALS2;
import org.allbinary.globals.URLGLOBALS;
import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil;
import org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.validate.ValidationComponentInterface;
import org.allbinary.logic.io.file.AbFile;
import org.allbinary.logic.io.file.FileData;
import org.allbinary.logic.io.path.AbPathData;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.string.CommonLabels;
import org.apache.commons.fileupload.FileItem;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class AddFileValidationView extends InventoryItemView implements ValidationComponentInterface {
    public final logUtil_AddFileValidationView : LogUtil;
    public final basicItemData_AddFileValidationView : BasicItemData;
    private static final ADDPRODUCT : String = "Add Product";
    private static final NEXTSTEP : String = jre.lang.JavaField.text(CommonLabels.getInstance().NEXT) + " Step";
    public function new(transformInfoInterface : TransformInfoInterface) {
        super(transformInfoInterface);
        this.logUtil_AddFileValidationView = LogUtil.getInstance();
        this.basicItemData_AddFileValidationView = BasicItemData.getInstance();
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
            if (StringValidationUtil.getInstance().isEmpty(command) || (Reflect.compare(command, AddFileValidationView.ADDPRODUCT) != 0 && Reflect.compare(command, NEXTSTEP) != 0)) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    var stringBuffer : StringMaker = new StringMaker();
                    stringBuffer.append("Invalid AdminCommand: ");
                    stringBuffer.append(command);
                    stringBuffer.append(" must be: ");
                    stringBuffer.append(AddFileValidationView.ADDPRODUCT);
                    stringBuffer.append(" or ");
                    stringBuffer.append(AddFileValidationView.NEXTSTEP);
                    this.logUtil_AddFileValidationView.putF(Std.string(stringBuffer), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            var basicItemValidation : BasicItemValidation = new BasicItemValidation(this.itemInterface);
            if (basicItemValidation.isValid() == false) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    this.logUtil_AddFileValidationView.putF(basicItemValidation.validationInfo(), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            var storeFrontInterface : StoreFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName());
            this.itemInterface.setCategory(storeFrontInterface.getCategoryPath() + this.itemInterface.getCategory());
            var fullCategory : String = Std.string(new StringMaker().append(URLGLOBALS.getWebappPath()).append(storeFrontInterface.getCurrentHostNamePath()).append(this.itemInterface.getCategory()));
            var categoryFile : AbFile = AbFile.createAbFile(fullCategory);
            if (!categoryFile.isDirectory()) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    this.logUtil_AddFileValidationView.putF("Category Does Not Exist: " + fullCategory, this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            if (InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.itemInterface.getId()) != null) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    this.logUtil_AddFileValidationView.putF("Item Already Exists", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            var imageFileItemObject : Any = this.getRequestHashMap().get(basicItemData_AddFileValidationView.IMAGE);
            if (HttpFileUploadUtil.getInstance().isValid(imageFileItemObject)) {
                var fileItem : FileItem = (cast imageFileItemObject : FileItem);
                var fileName : String = fileItem.getName();
                var size : haxe.Int64 = fileItem.getSize();
                HttpFileUploadUtil.log(fileItem);
                if (this.isValid_String_long(fileName, size) == false) {
                    return false;
                }
            }
            return true;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_AddFileValidationView.put("Exception in validation", this, this.commonStrings.IS_VALID, e);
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

    public function validationInfo_() : String {
        try {
            var stringBuffer : StringMaker = new StringMaker();
            var command : String = (cast this.getRequestHashMap().get(GLOBALS2.ADMINCOMMAND) : String);
            if (StringValidationUtil.getInstance().isEmpty(command) || (Reflect.compare(command, AddFileValidationView.ADDPRODUCT) != 0 && Reflect.compare(command, NEXTSTEP) != 0)) {
                return StringUtil.getInstance().EMPTY_STRING;
            }
            var basicItemValidation : BasicItemValidation = new BasicItemValidation(this.itemInterface);
            if (basicItemValidation.isValid() == false) {
                stringBuffer.append(basicItemValidation.validationInfo());
                stringBuffer.append("<br/>");
            }
            var storeFrontInterface : StoreFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName());
            var fullCategory : String = Std.string(new StringMaker().append(URLGLOBALS.getWebappPath()).append(storeFrontInterface.getCurrentHostNamePath()).append(this.itemInterface.getCategory()));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil_AddFileValidationView.putF("Category: " + fullCategory, this, "validationInfo()");
            }
            var categoryFile : AbFile = AbFile.createAbFile(fullCategory);
            if (!categoryFile.isDirectory()) {
                stringBuffer.append("Category ");
                stringBuffer.append(this.itemInterface.getCategory());
                stringBuffer.append(" does not exist.<br />");
            }
            try {
                if (InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.itemInterface.getId()) != null) {
                    stringBuffer.append("Id is already in use. Refresh the page for a valid id.<br/>");
                }
            } catch (e : MoneyException) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    this.logUtil_AddFileValidationView.putF("Existing Item With MoneyException", this, "validationInfo()");
                }
            }
            var anyType : Any = this.getRequestHashMap().get(basicItemData_AddFileValidationView.IMAGE);
            if (HttpFileUploadUtil.getInstance().isValid(anyType)) {
                var fileItem : FileItem = (cast anyType : FileItem);
                var fileName : String = fileItem.getName();
                var fileItemFieldName : String = fileItem.getFieldName();
                var size : haxe.Int64 = fileItem.getSize();
                this.validationInfo_StringMaker_String_String_long(stringBuffer, fileName, fileItemFieldName, size);
            }
            return Std.string(stringBuffer);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_AddFileValidationView.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Getting Validation Info";
        }
    }

    // throws Exception
    private function isValid_String_long(fileName : String, size : haxe.Int64) : Null<Bool> {
        final fileData : FileData = FileData.getInstance();
        if (size > fileData.MINIMAGEFILESIZE) {
            if (size < fileData.MAXIMAGEFILESIZE) {
                if (!StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)) {
                    return false;
                } else {
                    final pathData : AbPathData = AbPathData.getInstance();
                    final extension : String = pathData.getExtension(fileName);
                    final uploadMedia : UploadMediaSingleton = UploadMediaSingleton.getInstance();
                    if (!uploadMedia.isWriterSupported(extension) && !uploadMedia.isReaderSupported(extension)) {
                        return false;
                    }
                }
            } else {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    final stringBuffer : StringMaker = new StringMaker();
                    stringBuffer.append("File Size To Large: ");
                    stringBuffer.appendlong(size);
                    stringBuffer.append(">");
                    stringBuffer.appendint(jre.lang.JavaNumber.toInt(fileData.MAXIMAGEFILESIZE));
                    this.logUtil_AddFileValidationView.putF(Std.string(stringBuffer), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            this.processImageFiles();
        } else {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                final stringBuffer : StringMaker = new StringMaker();
                stringBuffer.append("File Size To Small: ");
                stringBuffer.appendlong(size);
                stringBuffer.append(">");
                stringBuffer.appendint(jre.lang.JavaNumber.toInt(fileData.MINIMAGEFILESIZE));
                this.logUtil_AddFileValidationView.putF(Std.string(stringBuffer), this, this.commonStrings.IS_VALID);
            }
            return false;
        }
        return true;
    }

    private function validationInfo_StringMaker_String_String_long(stringBuffer : StringMaker, fileName : String, fileItemFieldName : String, size : haxe.Int64) : Void {
        final fileData : FileData = FileData.getInstance();
        if (size > fileData.MINIMAGEFILESIZE) {
            if (Reflect.compare(fileItemFieldName, basicItemData_AddFileValidationView.IMAGE) == 0) {
                if (size < fileData.MAXIMAGEFILESIZE) {
                    if (!StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)) {
                        stringBuffer.append("FileName must be >");
                        stringBuffer.appendint(jre.lang.JavaNumber.toInt(fileData.MINLEN));
                        stringBuffer.append(" and <");
                        stringBuffer.appendint(jre.lang.JavaNumber.toInt(fileData.MAXLEN));
                        stringBuffer.append("<br/>");
                    } else {
                        final pathData : AbPathData = AbPathData.getInstance();
                        var extension : String = pathData.getExtension(fileName);
                        final uploadMedia : UploadMediaSingleton = UploadMediaSingleton.getInstance();
                        if (!uploadMedia.isWriterSupported(extension) && !uploadMedia.isReaderSupported(extension)) {
                            stringBuffer.append("Image type: ");
                            stringBuffer.append(extension);
                            stringBuffer.append(" not supported.<br />");
                        }
                    }
                } else {
                    stringBuffer.append("Image File Is To Large. ");
                    stringBuffer.appendint(jre.lang.JavaNumber.toInt(fileData.MINIMAGEFILESIZE));
                    stringBuffer.append(" < > ");
                    stringBuffer.appendint(jre.lang.JavaNumber.toInt(fileData.MAXIMAGEFILESIZE));
                    stringBuffer.append("<br/>");
                }
            }
        } else {
            stringBuffer.append("Image File Is To Small. ");
            stringBuffer.appendint(jre.lang.JavaNumber.toInt(fileData.MINIMAGEFILESIZE));
            stringBuffer.append(" < > ");
            stringBuffer.appendint(jre.lang.JavaNumber.toInt(fileData.MAXIMAGEFILESIZE));
            stringBuffer.append("<br/>");
        }
    }

    // throws Exception
    public override function getTransformInfoInterface() : TransformInfoInterface {
        return super.getTransformInfoInterface();
    }

}

