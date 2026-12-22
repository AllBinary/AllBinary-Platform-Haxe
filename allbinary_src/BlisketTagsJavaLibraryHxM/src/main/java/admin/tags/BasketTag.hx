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
package admin.tags;

import jre.lang.reflect.Method;
import jre.util.HashMap;
//import javax.servlet.jsp.JspTagException;
import admin.taghelpers.BasketHelperFactory;
import admin.taghelpers.BasketRequestHelperFactory;
import org.allbinary.business.context.modules.storefront.StoreFrontData;
import org.allbinary.business.user.commerce.inventory.basket.BasketData;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.LicensingException;
import tags.CustomTagSupport;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class BasketTag extends CustomTagSupport {
    public final logUtil : LogUtil;
    private var command : String = null;
    private var storeName : String = null;
    private var propertiesHashMap : HashMap<Dynamic, Dynamic> = null;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
    }

    public function setCommand(command : String) : Void {
        this.command = command;
    }

    public function setStoreName(value : String) : Void {
        this.storeName = value;
    }

    // throws LicensingException
    private function isBasketEmpty() : Bool {
        try {
            var anyType : Any = new BasketHelperFactory().getInstanceFor(this.propertiesHashMap, this.pageContext);
            var method : Method = jre.lang.JavaClass.getMethod(std.Type.getClass(anyType), "isBasketEmpty");
            var emptyBoolean : Null<Bool> = (cast method.invoke(anyType, null) : Null<Bool>);
            return emptyBoolean;
        } catch (e : LicensingException) {
            throw e;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isBasketEmpty()", e);
            }
            return true;
        }
    }

    // throws LicensingException
    private function addItemToBasket() : Bool {
        try {
            var anyType : Any = new BasketRequestHelperFactory().getInstanceFor(this.propertiesHashMap, this.pageContext);
            var method : Method = jre.lang.JavaClass.getMethod(std.Type.getClass(anyType), "addItemToBasket");
            var emptyBoolean : Null<Bool> = (cast method.invoke(anyType, null) : Null<Bool>);
            return emptyBoolean;
        } catch (e : LicensingException) {
            throw e;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to add item from Basket";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "addItemToBasket()", e);
            }
            return false;
        }
    }

    // throws LicensingException
    private function removeItemFromBasket() : Bool {
        try {
            var anyType : Any = new BasketRequestHelperFactory().getInstanceFor(this.propertiesHashMap, this.pageContext);
            var method : Method = jre.lang.JavaClass.getMethod(std.Type.getClass(anyType), "removeItemFromBasket");
            var emptyBoolean : Null<Bool> = (cast method.invoke(anyType, null) : Null<Bool>);
            return emptyBoolean;
        } catch (e : LicensingException) {
            throw e;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to remove item from Basket";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "removeItemFromBasket()", e);
            }
            return false;
        }
    }

    // throws LicensingException
    private function adjustBasket() : Bool {
        try {
            var anyType : Any = new BasketRequestHelperFactory().getInstanceFor(this.propertiesHashMap, this.pageContext);
            var method : Method = jre.lang.JavaClass.getMethod(std.Type.getClass(anyType), "adjustBasket");
            var emptyBoolean : Null<Bool> = (cast method.invoke(anyType, null) : Null<Bool>);
            return emptyBoolean;
        } catch (e : LicensingException) {
            throw e;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to Adjust Basket";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "adjustBasket()", e);
            }
            return false;
        }
    }

    // throws JspTagException
    public function doStartTag() : Int {
        try {
            if (this.command != null) {
                this.propertiesHashMap = StdUtil.getInstance().createHashMap();
                this.propertiesHashMap.put(StoreFrontData.getInstance().NAME, this.storeName);
                if (Reflect.compare(this.command, BasketData.INSERT) == 0) {
                    if (!this.addItemToBasket()) {
                        this.pageContext.getOut().println("Item is not currently being sold.<p/>");
                    }
                } else if (Reflect.compare(this.command, BasketData.DELETE) == 0) {
                    this.removeItemFromBasket();
                } else if (Reflect.compare(this.command, BasketData.ADJUST) == 0) {
                    this.adjustBasket();
                } else if (Reflect.compare(this.command, BasketData.ISEMPTY) == 0) {
                    if (this.isBasketEmpty()) {
                        return this.EVAL_BODY_INCLUDE;
                    } else {
                        return SKIP_BODY;
                    }
                }
            }
            return SKIP_BODY;
        } catch (e : LicensingException) {
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return SKIP_BODY;
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

