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
package org.allbinary.business.user.commerce.inventory.item;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlData;
import org.allbinary.logic.control.validate.Validation;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringValidationUtil;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class BasicItemValidation extends Validation {
    public final logUtil : LogUtil;
    private final MAXWEIGHT : Int = 14;
    private final MAXPRICE : Int = 14;
    private var itemInterface : ItemInterface;
    public function new(itemInterface : ItemInterface) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.itemInterface = itemInterface;
    }

    public override function isValid_() : Null<Bool> {
        try {
            if (this.itemInterface.getId() == null || jre.lang.JavaString.length(this.itemInterface.getId()) < 1 || jre.lang.JavaString.length(this.itemInterface.getId()) > AbSqlData.MAXNUM) {
                return false;
            }
            var stringValidationUtil : StringValidationUtil = StringValidationUtil.getInstance();
            if (this.itemInterface.getId() != null && !stringValidationUtil.isNumber(this.itemInterface.getId())) {
                return false;
            }
            if (this.itemInterface.getNumber() == null || jre.lang.JavaString.length(this.itemInterface.getNumber()) < 1 || jre.lang.JavaString.length(this.itemInterface.getNumber()) > AbSqlData.MAXNUM) {
                return false;
            }
            if (this.itemInterface.getNumber() != null && !stringValidationUtil.isNumber(this.itemInterface.getNumber())) {
                return false;
            }
            if (this.itemInterface.getInBaskets() == null || jre.lang.JavaString.length(this.itemInterface.getInBaskets()) < 1 || jre.lang.JavaString.length(this.itemInterface.getInBaskets()) > AbSqlData.MAXNUM) {
                return false;
            }
            if (this.itemInterface.getInBaskets() != null && !stringValidationUtil.isNumber(this.itemInterface.getInBaskets())) {
                return false;
            }
            if (this.itemInterface.getWeight() == null || jre.lang.JavaString.length(this.itemInterface.getWeight()) < 1 || jre.lang.JavaString.length(this.itemInterface.getWeight()) > this.MAXWEIGHT) {
                return false;
            }
            if (this.itemInterface.getWeight() != null && !stringValidationUtil.isNumber(this.itemInterface.getWeight())) {
                return false;
            }
            if (this.itemInterface.getEnabled() == null || jre.lang.JavaString.length(this.itemInterface.getEnabled()) < 1 || jre.lang.JavaString.length(this.itemInterface.getEnabled()) > AbSqlData.MAXSTRING) {
                return false;
            }
            if (this.itemInterface.getNewOrUsed() == null || jre.lang.JavaString.length(this.itemInterface.getNewOrUsed()) < 1 || jre.lang.JavaString.length(this.itemInterface.getNewOrUsed()) > AbSqlData.MAXSTRING) {
                return false;
            }
            if (this.itemInterface.getSummary() == null || jre.lang.JavaString.length(this.itemInterface.getSummary()) < 1 || jre.lang.JavaString.length(this.itemInterface.getSummary()) > AbSqlData.MAXSTRING) {
                return false;
            }
            if (this.itemInterface.getDescription() == null || jre.lang.JavaString.length(this.itemInterface.getDescription()) < 1 || jre.lang.JavaString.length(this.itemInterface.getDescription()) > AbSqlData.MAXBLOB) {
                return false;
            }
            if (this.itemInterface.getKeywords() == null || jre.lang.JavaString.length(this.itemInterface.getKeywords()) < 1 || jre.lang.JavaString.length(this.itemInterface.getKeywords()) > AbSqlData.MAXSTRING) {
                return false;
            }
            if (this.itemInterface.getCategory() == null || jre.lang.JavaString.length(this.itemInterface.getCategory()) < 1 || jre.lang.JavaString.length(this.itemInterface.getCategory()) > AbSqlData.MAXSTRING) {
                return false;
            }
            if (this.itemInterface.getType() == null || jre.lang.JavaString.length(this.itemInterface.getType()) < 1 || jre.lang.JavaString.length(this.itemInterface.getType()) > AbSqlData.MAXSTRING) {
                return false;
            }
            if (this.itemInterface.getPrice() == null || !this.itemInterface.getPrice().isValid()) {
                return false;
            }
            if (this.itemInterface.getCustoms() == null || jre.lang.JavaString.length(this.itemInterface.getCustoms()) < 1 || jre.lang.JavaString.length(this.itemInterface.getCustoms()) > AbSqlData.MAXNUM) {
                return false;
            }
            if (this.itemInterface.getDownloads() == null || jre.lang.JavaString.length(this.itemInterface.getDownloads()) < 1 || jre.lang.JavaString.length(this.itemInterface.getDownloads()) > AbSqlData.MAXNUM) {
                return false;
            }
            if (this.itemInterface.getGroups() == null || jre.lang.JavaString.length(this.itemInterface.getGroups()) < 1 || jre.lang.JavaString.length(this.itemInterface.getGroups()) > AbSqlData.MAXNUM) {
                return false;
            }
            if (this.itemInterface.getOptions() == null || jre.lang.JavaString.length(this.itemInterface.getOptions()) < 1 || jre.lang.JavaString.length(this.itemInterface.getOptions()) > AbSqlData.MAXNUM) {
                return false;
            }
            if (this.itemInterface.getPermissions() == null || jre.lang.JavaString.length(this.itemInterface.getPermissions()) < 1 || jre.lang.JavaString.length(this.itemInterface.getPermissions()) > AbSqlData.MAXNUM) {
                return false;
            }
            if (this.itemInterface.getSpecials() == null || jre.lang.JavaString.length(this.itemInterface.getSpecials()) < 1 || jre.lang.JavaString.length(this.itemInterface.getSpecials()) > AbSqlData.MAXNUM) {
                return false;
            }
            return true;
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
            if (this.itemInterface.getId() == null || jre.lang.JavaString.length(this.itemInterface.getId()) < 1 || jre.lang.JavaString.length(this.itemInterface.getId()) > AbSqlData.MAXNUM) {
                stringBuffer.append("Id is invalid. Must be number < " + jre.lang.JavaField.text(AbSqlData.MAXNUM) + " and > 0 digits.<br />");
            }
            var stringValidationUtil : StringValidationUtil = StringValidationUtil.getInstance();
            if (this.itemInterface.getId() != null && !stringValidationUtil.isNumber(this.itemInterface.getId())) {
                stringBuffer.append("Id is invalid. Must be > 0.<br />");
            }
            if (this.itemInterface.getNumber() == null || jre.lang.JavaString.length(this.itemInterface.getNumber()) < 1 || jre.lang.JavaString.length(this.itemInterface.getNumber()) > AbSqlData.MAXNUM) {
                stringBuffer.append("Number of items is invalid. Must be number < " + jre.lang.JavaField.text(AbSqlData.MAXNUM) + " and > 0 digits.<br />");
            }
            if (this.itemInterface.getNumber() != null && !stringValidationUtil.isNumber(this.itemInterface.getNumber())) {
                stringBuffer.append("Number of items value is not a valid number.<br />");
            }
            if (this.itemInterface.getInBaskets() == null || jre.lang.JavaString.length(this.itemInterface.getInBaskets()) < 1 || jre.lang.JavaString.length(this.itemInterface.getInBaskets()) > AbSqlData.MAXNUM) {
                stringBuffer.append("Number in baskets is invalid. Must be < " + jre.lang.JavaField.text(AbSqlData.MAXNUM) + " and > 0 digits.<br />");
            }
            if (this.itemInterface.getInBaskets() != null && !stringValidationUtil.isNumber(this.itemInterface.getInBaskets())) {
                stringBuffer.append("In Baskets value is not a valid number.<br />");
            }
            if (this.itemInterface.getWeight() == null || jre.lang.JavaString.length(this.itemInterface.getWeight()) < 1 || jre.lang.JavaString.length(this.itemInterface.getWeight()) > this.MAXWEIGHT) {
                stringBuffer.append("Weight value is invalid. Must be < " + this.MAXWEIGHT + " and > 0 digits.<br />");
            }
            if (this.itemInterface.getWeight() != null && !stringValidationUtil.isNumber(this.itemInterface.getWeight())) {
                stringBuffer.append("Weight value is not a valid number.<br />");
            }
            if (this.itemInterface.getEnabled() == null || jre.lang.JavaString.length(this.itemInterface.getEnabled()) < 1 || jre.lang.JavaString.length(this.itemInterface.getEnabled()) > AbSqlData.MAXSTRING) {
                stringBuffer.append("For Sale value is invalid. Must be < " + jre.lang.JavaField.text(AbSqlData.MAXSTRING) + " and > 0 characters long.<br />");
            }
            if (this.itemInterface.getNewOrUsed() == null || jre.lang.JavaString.length(this.itemInterface.getNewOrUsed()) < 1 || jre.lang.JavaString.length(this.itemInterface.getNewOrUsed()) > AbSqlData.MAXSTRING) {
                stringBuffer.append("New Or Used value is invalid. Must be < " + jre.lang.JavaField.text(AbSqlData.MAXSTRING) + " and > 0 characters long.<br />");
            }
            if (this.itemInterface.getSummary() == null || jre.lang.JavaString.length(this.itemInterface.getSummary()) < 1 || jre.lang.JavaString.length(this.itemInterface.getSummary()) > AbSqlData.MAXSTRING) {
                stringBuffer.append("Summary value is invalid. Must be < " + jre.lang.JavaField.text(AbSqlData.MAXSTRING) + " and > 0 characters long.<br />");
            }
            if (this.itemInterface.getDescription() == null || jre.lang.JavaString.length(this.itemInterface.getDescription()) < 1 || jre.lang.JavaString.length(this.itemInterface.getDescription()) > AbSqlData.MAXBLOB) {
                stringBuffer.append("Description value is invalid. Must be < " + jre.lang.JavaField.text(AbSqlData.MAXBLOB) + " and > 0 characters long.<br />");
            }
            if (this.itemInterface.getKeywords() == null || jre.lang.JavaString.length(this.itemInterface.getKeywords()) < 1 || jre.lang.JavaString.length(this.itemInterface.getKeywords()) > AbSqlData.MAXSTRING) {
                stringBuffer.append("Keywords value is invalid. Must be < " + jre.lang.JavaField.text(AbSqlData.MAXSTRING) + " and > 0 characters long.<br />");
            }
            if (this.itemInterface.getCategory() == null || jre.lang.JavaString.length(this.itemInterface.getCategory()) < 1 || jre.lang.JavaString.length(this.itemInterface.getCategory()) > AbSqlData.MAXSTRING) {
                stringBuffer.append("Category value is invalid. Must be < " + jre.lang.JavaField.text(AbSqlData.MAXSTRING) + " and > 0 characters long.<br />");
            }
            if (this.itemInterface.getType() == null || jre.lang.JavaString.length(this.itemInterface.getType()) < 1 || jre.lang.JavaString.length(this.itemInterface.getType()) > AbSqlData.MAXSTRING) {
                stringBuffer.append("Type value is invalid. Must be < " + jre.lang.JavaField.text(AbSqlData.MAXSTRING) + " and > 0 characters long.<br />");
            }
            if (this.itemInterface.getPrice() == null || !this.itemInterface.getPrice().isValid()) {
                stringBuffer.append("Price value is invalid. Must be < " + this.MAXPRICE + " and > 0 in length.<br />");
            }
            if (this.itemInterface.getCustoms() == null || jre.lang.JavaString.length(this.itemInterface.getCustoms()) < 1 || jre.lang.JavaString.length(this.itemInterface.getCustoms()) > AbSqlData.MAXNUM) {
                stringBuffer.append("Custom items value is invalid. Must be number < " + jre.lang.JavaField.text(AbSqlData.MAXNUM) + " and > 0 digits.<br />");
            }
            if (this.itemInterface.getDownloads() == null || jre.lang.JavaString.length(this.itemInterface.getDownloads()) < 1 || jre.lang.JavaString.length(this.itemInterface.getDownloads()) > AbSqlData.MAXNUM) {
                stringBuffer.append("Downloadable item value is invalid. Must be number < " + jre.lang.JavaField.text(AbSqlData.MAXNUM) + " and > 0 digits.<br />");
            }
            if (this.itemInterface.getGroups() == null || jre.lang.JavaString.length(this.itemInterface.getGroups()) < 1 || jre.lang.JavaString.length(this.itemInterface.getGroups()) > AbSqlData.MAXNUM) {
                stringBuffer.append("Group item value is invalid. Must be number < " + jre.lang.JavaField.text(AbSqlData.MAXNUM) + " and > 0 digits.<br />");
            }
            if (this.itemInterface.getOptions() == null || jre.lang.JavaString.length(this.itemInterface.getOptions()) < 1 || jre.lang.JavaString.length(this.itemInterface.getOptions()) > AbSqlData.MAXNUM) {
                stringBuffer.append("Option item value is invalid. Must be number < " + jre.lang.JavaField.text(AbSqlData.MAXNUM) + " and > 0 digits.<br />");
            }
            if (this.itemInterface.getPermissions() == null || jre.lang.JavaString.length(this.itemInterface.getPermissions()) < 1 || jre.lang.JavaString.length(this.itemInterface.getPermissions()) > AbSqlData.MAXNUM) {
                stringBuffer.append("Permission item value is invalid. Must be number < " + jre.lang.JavaField.text(AbSqlData.MAXNUM) + " and > 0 digits.<br />");
            }
            if (this.itemInterface.getSpecials() == null || jre.lang.JavaString.length(this.itemInterface.getSpecials()) < 1 || jre.lang.JavaString.length(this.itemInterface.getSpecials()) > AbSqlData.MAXNUM) {
                stringBuffer.append("Special item value is invalid. Must be number < " + jre.lang.JavaField.text(AbSqlData.MAXNUM) + " and > 0 digits.<br />");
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

}

