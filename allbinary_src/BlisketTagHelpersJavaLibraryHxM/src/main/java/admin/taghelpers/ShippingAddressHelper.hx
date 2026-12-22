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
package admin.taghelpers;

import jre.util.HashMap;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.jsp.PageContext;
import org.allbinary.business.installer.Portion;
import org.allbinary.business.user.UserData;
import org.allbinary.business.user.address.StreetAddress;
import org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory;
import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity;
import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory;
import org.allbinary.logic.communication.http.request.session.WeblisketSession;
import org.allbinary.logic.communication.http.request.session.WeblisketSessionData;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlTableUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class ShippingAddressHelper extends BasicTable {
    public final logUtil : LogUtil;
    private final stringUtil : StringUtil;
    private var weblisketSession : WeblisketSession;
    private var request : HttpServletRequest;
    private var userName : String = null;
    private var streetAddress : StreetAddress = null;
    private final portion : Portion;
    public function new(hashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.request = (cast pageContext.getRequest() : HttpServletRequest);
        this.weblisketSession = new WeblisketSession(hashMap, pageContext);
        this.portion = new Portion(hashMap);
        this.getAddressForm();
    }

    private function getAddressForm() : Void {
        this.userName = this.request.getParameter(UserData.USERNAME);
        if (this.userName == null) {
            this.userName = this.request.getParameter(WeblisketSessionData.REMOVABLEUSERNAME);
        }
        this.streetAddress = new StreetAddress(this.request);
    }

    public override function drop() : String {
        try {
            var success : String = new ShippingAddressesEntity(this.stringUtil.EMPTY_STRING).drop();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF(success, this, this.commonStrings.DROP);
            }
            return success;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to drop Admin table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error;
        }
    }

    public override function create() : String {
        try {
            var success : String = new ShippingAddressesEntity(this.stringUtil.EMPTY_STRING).createTable();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF(success, this, "create()");
            }
            return success;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to create user table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e);
            }
            return error;
        }
    }

    public override function restore() : String {
        try {
            final success : String = "Restore Successful";
            final result : String = AbSqlTableUtil.getInstance().restoreTable(new ShippingAddressesEntity(StringUtil.getInstance().EMPTY_STRING), portion);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF(success, this, "restore()");
            }
            return result;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to restore backup";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e);
            }
            return error;
        }
    }

    public override function backup() : String {
        try {
            final success : String = "Backup Successful";
            final result : String = AbSqlTableUtil.getInstance().backupTable(new ShippingAddressesEntity(StringUtil.getInstance().EMPTY_STRING));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF(success, this, "backup()");
            }
            return result;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to make backup";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e);
            }
            return error;
        }
    }

    public function insert() : String {
        try {
            var success : String = "Successfully Added Shipping Address";
            ShippingAddressesEntityFactory.getInstance().getInstanceFor(this.weblisketSession.getUserName()).add(this.streetAddress);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF(success, this, "insert");
            }
            return success;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to add Shipping streetAddress";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insert", e);
            }
            return error;
        }
    }

    public function update() : String {
        try {
            var success : String = "Successfully Updated Shipping Address";
            ShippingAddressesEntityFactory.getInstance().getInstanceFor(this.weblisketSession.getUserName()).update(this.streetAddress);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF("Successfull update of a Users Shipping Address table", this, "update()");
            }
            return success;
        } catch (e : haxe.Exception) {
            var error : String = "Failed update of a Users Shipping Address Table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update", e);
            }
            return error;
        }
    }

    private function setToBillingAddress() : String {
        try {
            var streetAddress : StreetAddress = BillingAddressesEntityFactory.getInstance().getInstanceFor(this.weblisketSession.getUserName()).getDefault();
            if (streetAddress != null) {
                ShippingAddressesEntityFactory.getInstance().getInstanceFor(this.weblisketSession.getUserName()).add(streetAddress);
            } else {
                return "No Billing Address";
            }
            return StringUtil.getInstance().EMPTY_STRING;
        } catch (e : haxe.Exception) {
            var error : String = "Failed Setting Shipping address to Billing Address";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setToBillingAddress()", e);
            }
            return error;
        }
    }

    public function delete() : String {
        try {
            var success : String = "Successfully Removed Shipping Address";
            ShippingAddressesEntityFactory.getInstance().getInstanceFor(this.weblisketSession.getUserName()).remove(this.streetAddress.getId());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF(success, this, "remove()");
            }
            return success;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to remove Shipping Address";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "remove()", e);
            }
            return error;
        }
    }

    public function set() : String {
        try {
            var success : String = "Successfully Set Shipping Address";
            ShippingAddressesEntityFactory.getInstance().getInstanceFor(this.weblisketSession.getUserName()).setDefault(this.streetAddress.getId());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF(success, this, "set()");
            }
            return success;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to set Shipping Address";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "set()", e);
            }
            return error;
        }
    }

}

